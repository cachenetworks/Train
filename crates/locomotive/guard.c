// Turns a stack overflow of the first thread into a Train panic. Linked into
// executables only: a library must not change its host's handlers.
// shortcut: tasks still end with the system's signal on Unix; to cover them,
// give every task an alternate stack in tasks.c.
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

static int install(void) {
    ULONG room = 65536; // left for the handler
    SetThreadStackGuarantee(&room);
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

static char room[65536]; // the stack of the handler
static uintptr_t top;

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

__attribute__((constructor)) static void install(void) {
    int here;
    stack_t stack = {.ss_sp = room, .ss_size = sizeof room};
    struct sigaction action = {0};
    top = (uintptr_t)&here;
    action.sa_sigaction = overflowed;
    action.sa_flags = SA_SIGINFO | SA_ONSTACK;
    if (sigaltstack(&stack, NULL) != 0) return;
    sigaction(SIGSEGV, &action, NULL);
    sigaction(SIGBUS, &action, NULL); // macOS
}
#endif
