// Turns a stack overflow into a Train panic. Linked into executables only: a
// library must not change its host's handlers. tasks.c calls
// train_guard_thread in every task.
void train_flush_stdout(void);
static const char text[] = "train: panic: stack overflow\n";

#ifdef _WIN32
#include <windows.h>

static LONG WINAPI overflowed(EXCEPTION_POINTERS *e) {
    DWORD n;
    if (e->ExceptionRecord->ExceptionCode != EXCEPTION_STACK_OVERFLOW) return EXCEPTION_CONTINUE_SEARCH;
    train_flush_stdout();
    WriteFile(GetStdHandle(STD_ERROR_HANDLE), text, sizeof text - 1, &n, NULL);
    TerminateProcess(GetCurrentProcess(), 101);
    return EXCEPTION_CONTINUE_SEARCH;
}

void train_guard_thread(void) {
    ULONG room = 65536; // left for the handler
    SetThreadStackGuarantee(&room);
}

static int install(void) {
    train_guard_thread();
    AddVectoredExceptionHandler(1, overflowed);
    return 0;
}
#pragma section(".CRT$XCU", read)
__declspec(allocate(".CRT$XCU")) int (*train_guard)(void) = install;
#pragma comment(linker, "/include:train_guard")
#else
#define _GNU_SOURCE
#include <signal.h>
#include <stdint.h>
#include <sys/resource.h>
#include <unistd.h>

static _Thread_local char room[65536]; // the stack of the handler
static _Thread_local uintptr_t top;

static void overflowed(int sig, siginfo_t *info, void *context) {
    (void)context;
    struct rlimit limit;
    uintptr_t at = (uintptr_t)info->si_addr;
    // Between the end of the stack, or up to a megabyte beyond it, and its top.
    if (at < top && getrlimit(RLIMIT_STACK, &limit) == 0 && limit.rlim_cur != RLIM_INFINITY &&
        top - at < limit.rlim_cur + 1048576) {
        train_flush_stdout();
        if (write(2, text, sizeof text - 1) < 0) _exit(102);
        _exit(101);
    }
    signal(sig, SIG_DFL); // any other fault ends the process as without a handler
    raise(sig);
}

void train_guard_thread(void) {
    int here;
    stack_t stack = {.ss_sp = room, .ss_size = sizeof room};
    top = (uintptr_t)&here;
    sigaltstack(&stack, NULL);
}

__attribute__((constructor)) static void install(void) {
    // Executables launched from a compiler configured with an unlimited
    // stack still need a finite guard. Otherwise endless recursion can
    // exhaust process memory without reaching a diagnosable stack limit.
    // Preserve any explicit finite limit, and never raise the hard limit.
    struct rlimit limit;
    if (getrlimit(RLIMIT_STACK, &limit) == 0 && limit.rlim_cur == RLIM_INFINITY) {
        limit.rlim_cur = 64 * 1024 * 1024;
        if (limit.rlim_max < limit.rlim_cur) limit.rlim_cur = limit.rlim_max;
        if (setrlimit(RLIMIT_STACK, &limit) != 0) {
            static const char failed[] = "train: panic: cannot establish stack limit\n";
            if (write(2, failed, sizeof failed - 1) < 0) _exit(102);
            _exit(101);
        }
    }
    struct sigaction action = {0};
    action.sa_sigaction = overflowed;
    action.sa_flags = SA_SIGINFO | SA_ONSTACK;
    train_guard_thread();
    sigaction(SIGSEGV, &action, NULL);
    sigaction(SIGBUS, &action, NULL); // macOS
}
#endif
