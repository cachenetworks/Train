// Train's worker ABI transports fixed-width scalar bits in 64-bit cells.
// A handle is private to the generated launch/join sequence in the parent.
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <process.h>
typedef HANDLE Thread;
#else
#include <pthread.h>
typedef pthread_t Thread;
#endif

typedef uint64_t (*Worker)(const uint64_t *);
typedef struct Task {
    Thread thread;
    Worker run;
    uint64_t result;
    uint64_t *input;
    // Set by train_cancel; read by the worker through train_cancelled.
    // Guarded by flag_mutex so race detectors can see the synchronisation.
    int cancelled;
} Task;

// The task the current thread is running (NULL on the main thread).
#ifdef _MSC_VER
static __declspec(thread) Task *current;
static SRWLOCK flag_mutex = SRWLOCK_INIT;
static void lock_flags(void) { AcquireSRWLockExclusive(&flag_mutex); }
static void unlock_flags(void) { ReleaseSRWLockExclusive(&flag_mutex); }
#else
static _Thread_local Task *current;
static pthread_mutex_t flag_mutex = PTHREAD_MUTEX_INITIALIZER;
static void lock_flags(void) { pthread_mutex_lock(&flag_mutex); }
static void unlock_flags(void) { pthread_mutex_unlock(&flag_mutex); }
#endif


// `say` holds this while it writes a line, so lines of two tasks do not mix.
#ifdef _WIN32
static SRWLOCK say_mutex = SRWLOCK_INIT;
void train_say_begin(void) { AcquireSRWLockExclusive(&say_mutex); }
void train_say_end(void) { ReleaseSRWLockExclusive(&say_mutex); }
#else
static pthread_mutex_t say_mutex = PTHREAD_MUTEX_INITIALIZER;
void train_say_begin(void) { pthread_mutex_lock(&say_mutex); }
void train_say_end(void) { pthread_mutex_unlock(&say_mutex); }
#endif

// Generated programs export train_flush_stdout; standalone builds of this
// runtime (tests) fall back to a no-op.
#ifdef _MSC_VER
void train_flush_stdout_none_tasks(void) {}
#pragma comment(linker, "/alternatename:train_flush_stdout=train_flush_stdout_none_tasks")
void train_flush_stdout(void);
#else
__attribute__((weak)) void train_flush_stdout(void) {}
#endif
// Defined by guard.c in executables; a library has no guard.
#ifdef _MSC_VER
void train_guard_thread_none(void) {}
#pragma comment(linker, "/alternatename:train_guard_thread=train_guard_thread_none")
void train_guard_thread(void);
#else
__attribute__((weak)) void train_guard_thread(void) {}
#endif
static void fail_task(const char *message) {
    train_flush_stdout();
    fprintf(stderr, "train: panic: %s\n", message);
    // Other workers may still be running or panicking. Do not run atexit
    // handlers concurrently with them.
    _Exit(101);
}

#ifdef _WIN32
static unsigned __stdcall execute(void *opaque)
#else
static void *execute(void *opaque)
#endif
{
    Task *task = opaque;
    current = task;
    train_guard_thread();
    task->result = task->run(task->input);
    return 0;
}

Task *train_spawn(Worker fn, const uint64_t *input, uint64_t count) {
    if (count > 64 || (count && !input)) fail_task("invalid task argument array");
    Task *task = calloc(1, sizeof *task);
    if (!task) fail_task("task allocation failed");
    task->run = fn;
    if (count) {
        task->input = malloc((size_t)count * sizeof *input);
        if (!task->input) fail_task("task argument allocation failed");
        memcpy(task->input, input, (size_t)count * sizeof *input);
    }
#ifdef _WIN32
    task->thread = (HANDLE)_beginthreadex(NULL, 0, execute, task, 0, NULL);
    if (!task->thread) fail_task("worker creation failed");
#else
    if (pthread_create(&task->thread, NULL, execute, task)) fail_task("worker creation failed");
#endif
    return task;
}
uint64_t train_join(Task *task) {
#ifdef _WIN32
    if (WaitForSingleObject(task->thread, INFINITE) != WAIT_OBJECT_0) fail_task("join failed");
    CloseHandle(task->thread);
#else
    if (pthread_join(task->thread, NULL)) fail_task("join failed");
#endif
    uint64_t result = task->result;
    free(task->input);
    free(task);
    return result;
}

// FIFO per signal. Search under the lock and recheck after every wakeup,
// including notifications for a different signal.
typedef struct Message {
    uint64_t channel, bits;
    struct Message *next;
} Message;
static Message *first, *last;
static int registered;

#ifdef _WIN32
static SRWLOCK mutex = SRWLOCK_INIT;
static CONDITION_VARIABLE changed = CONDITION_VARIABLE_INIT;
static void lock(void) { AcquireSRWLockExclusive(&mutex); }
static void unlock(void) { ReleaseSRWLockExclusive(&mutex); }
static void notify(void) { WakeAllConditionVariable(&changed); }
static int wait_changed(void) { return SleepConditionVariableSRW(&changed, &mutex, INFINITE, 0) != 0; }
#else
static pthread_mutex_t mutex = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t changed = PTHREAD_COND_INITIALIZER;
static void lock(void) { pthread_mutex_lock(&mutex); }
static void unlock(void) { pthread_mutex_unlock(&mutex); }
static void notify(void) { pthread_cond_broadcast(&changed); }
static int wait_changed(void) { return pthread_cond_wait(&changed, &mutex) == 0; }
#endif

static void clear_messages(void) {
    lock();
    while (first) {
        Message *old = first;
        first = old->next;
        free(old);
    }
    last = NULL;
    unlock();
}

void train_emit(uint64_t channel, uint64_t bits) {
    Message *item = malloc(sizeof *item);
    if (!item) fail_task("signal allocation failed");
    item->channel = channel;
    item->bits = bits;
    item->next = NULL;
    lock();
    if (!registered) {
        if (atexit(clear_messages)) {
            unlock();
            fail_task("signal registration failed");
        }
        registered = 1;
    }
    if (last) last->next = item;
    else first = item;
    last = item;
    notify();
    unlock();
}

uint64_t train_listen(uint64_t channel) {
    lock();
    for (;;) {
        Message *prev = NULL;
        for (Message *m = first; m; prev = m, m = m->next) {
            if (m->channel != channel) continue;
            if (prev) prev->next = m->next;
            else first = m->next;
            if (last == m) last = prev;
            uint64_t bits = m->bits;
            free(m);
            unlock();
            return bits;
        }
        if (!wait_changed()) {
            unlock();
            fail_task("signal wait failed");
        }
    }
}

// Cooperative cancellation: request that the task stop, then wait for it.
// The worker decides when to observe the request; its result is discarded.
void train_cancel(Task *task) {
    lock_flags();
    task->cancelled = 1;
    unlock_flags();
    (void)train_join(task);
}

// Whether the running worker has been asked to stop. Always 0 on the main
// thread.
uint64_t train_cancelled(void) {
    if (!current) return 0;
    lock_flags();
    int flag = current->cancelled;
    unlock_flags();
    return flag ? 1 : 0;
}
