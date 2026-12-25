// Exercise thread-local allocation lists and the shared FIFO independently.
#include <assert.h>
#include "../crates/locomotive/collections.c"

// A frame, as a compiled function opens and closes one.
static U enter(void) { return train_collection(14, NULL, 0, 0, 0); }
static void leave(U frame) { train_collection(16, (Buffer *)frame, 0, 0, 0); }

typedef struct Task Task;
typedef uint64_t (*Worker)(const uint64_t *);
extern Task *train_spawn(Worker fn, const uint64_t *input, uint64_t count);
extern uint64_t train_join(Task *task);

static Task *spawn_one(Worker fn, uint64_t n) {
    return train_spawn(fn, &n, 1);
}
extern void train_emit(uint64_t channel, uint64_t bits);
extern uint64_t train_listen(uint64_t channel);

static uint64_t producer(const uint64_t *args) {
    uint64_t n = args[0];
    assert(!head);
    U frame = enter();
    Buffer *local = allocate(8, 1, 8, 0)->buffer;
    local->data[0] = 42;
    for (int i = 0; i < 100; ++i) {
        train_emit(1, (uint64_t)(n + i));
        train_emit(2, (uint64_t)i);
    }
    assert(local->data[0] == 42);
    leave(frame);
    assert(!head);
    return n;
}

static uint64_t consumer(const uint64_t *args) {
    uint64_t n = args[0];
    assert(!head);
    U frame = enter();
    allocate(16, 8, 16, 0);
    for (int i = 0; i < 100; ++i) {
        assert(train_listen(2) == (uint64_t)i);
        assert(train_listen(1) == (uint64_t)(n + i));
    }
    leave(frame);
    assert(!head);
    return n;
}

// Each consumer owns a distinct row. The parent reads the rows only after
// both joins. Count every value to detect duplication as well as loss.
static unsigned received[2][200];

static uint64_t shared_producer(const uint64_t *args) {
    uint64_t n = args[0];
    for (int i = 0; i < 100; ++i) {
        train_emit(4, (uint64_t)(n * 100 + i));
    }
    return n;
}

static uint64_t shared_consumer(const uint64_t *args) {
    uint64_t n = args[0];
    for (int i = 0; i < 100; ++i) {
        uint64_t value = train_listen(4);
        assert(value < 200);
        ++received[n][value];
    }
    return n;
}

static uint64_t nested(const uint64_t *args) {
    uint64_t n = args[0];
    assert(!head);
    Task *inner = spawn_one(shared_producer, n);
    return train_join(inner);
}

static uint64_t panic_worker(const uint64_t *args) {
    uint64_t n = args[0];
    train_emit((uint64_t)(5 + n), 1);
    train_listen((uint64_t)(6 - n));
    fail("concurrent worker panic");
    return n;
}

int main(int argc, char **argv) {
    if (argc == 2 && strcmp(argv[1], "--panic") == 0) {
        Task *a = spawn_one(panic_worker, 0);
        Task *b = spawn_one(panic_worker, 1);
        train_join(a);
        train_join(b);
        return 1; // A panic must terminate the process before either join returns.
    }
    U frame = enter();
    Buffer *parent = allocate(4, 1, 4, 0)->buffer;
    parent->data[0] = 17;
    Allocation *base = head;
    for (int i = 0; i < 100; ++i) {
        Task *reader = spawn_one(consumer, i);
        Task *writer = spawn_one(producer, i);
        assert(train_join(reader) == (uint64_t)i);
        assert(train_join(writer) == (uint64_t)i);
        assert(head == base && parent->data[0] == 17);
    }
    for (int i = 0; i < 20; ++i) {
        for (int j = 0; j < 200; ++j) received[0][j] = received[1][j] = 0;
        Task *reader0 = spawn_one(shared_consumer, 0);
        Task *reader1 = spawn_one(shared_consumer, 1);
        Task *writer0 = spawn_one(nested, 0);
        Task *writer1 = spawn_one(nested, 1);
        assert(train_join(reader0) == 0);
        assert(train_join(reader1) == 1);
        assert(train_join(writer0) == 0);
        assert(train_join(writer1) == 1);
        for (int j = 0; j < 200; ++j) assert(received[0][j] + received[1][j] == 1);
        assert(head == base && parent->data[0] == 17);
    }
    leave(frame);
    assert(!head);
    // Process-exit cleanup also releases messages that were never received.
    train_emit(3, 1);
    return 0;
}
