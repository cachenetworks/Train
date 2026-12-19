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
} Task;

static void fail_task(const char *message) {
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
