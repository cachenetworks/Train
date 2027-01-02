# Concurrency

Train runs work at the same time on real threads, and the compiler makes sure
that you collect every result.

## Workers

A worker is an `async fn`. Start one and wait for its result with `await`:

```train
async fn sum_to(n: i64) -> i64 {
    let mut total = 0;
    for i in 1..=n { total += i; }
    total
}

depart {
    say(await sum_to(1000));
}
```

```text
500500
```

`await` on its own waits straight away. To run several at once, use `track`.

## Running a group

Every worker in a `track` block runs on its own thread. The block ends when all
of them have finished, and the results are ordinary variables after it:

```train
async fn count_primes(from: i64, to: i64) -> i64 {
    let mut found = 0;
    for n in from..to {
        let mut prime = n > 1;
        let mut d = 2;
        while prime && d * d <= n {
            if n % d == 0 { prime = false; }
            d += 1;
        }
        if prime { found += 1; }
    }
    found
}

depart {
    track {
        let a = count_primes(0, 5000);
        let b = count_primes(5000, 10000);
    }
    say(a + b);
}
```

```text
1229
```

## Starting, waiting and cancelling

`spawn` starts a worker and gives you a handle. Later, `await` the handle or
`cancel` it:

```train
async fn search(limit: i64) -> i64 {
    let mut n = 0;
    while n < limit {
        if cancelled() { return -1; }
        n += 1;
    }
    n
}

depart {
    let quick = spawn search(10);
    let slow = spawn search(9223372036854775807);
    say(await quick);
    cancel slow;
}
```

```text
10
```

- Each handle must be awaited or cancelled exactly once, on every path. The
  compiler checks this.
- `cancel` asks the worker to stop and waits until it has. The worker has to look
  at `cancelled()` now and then; one that never does runs to its end.

```train
// error: T0087
async fn work() -> i64 { 1 }

depart {
    let task = spawn work();
    say("forgot to wait");
}
```

## Signals

A signal is a queue that threads share. `emit` sends a message, and `listen`
waits for one:

```train
signal progress: i64;

async fn download(parts: i64) -> i64 {
    for i in 1..=parts { emit progress(i); }
    0
}

depart {
    let task = spawn download(3);
    for _ in 0..3 { say("part {listen progress()}"); }
    await task;
}
```

```text
part 1
part 2
part 3
```

Messages arrive in the order they were sent. A message can be a `bool`, `i32`,
`u32`, `i64`, `u64`, `f32` or `f64`.

> [!WARNING]
> `listen` waits for ever when nobody sends. Make sure there is one message for
> every `listen`.

## Limits

- A worker takes and returns numbers, `bool` and `char` only. Text, lists and
  structs cannot cross to another thread.
- A worker is a plain function of the same file: not a method, not generic.
- Handles cannot be stored, passed or returned.
- There is no thread pool. Each worker is one thread, so start a few big ones
  rather than thousands of small ones.

Next: [Modules](modules.md)
