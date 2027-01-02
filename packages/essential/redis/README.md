# redis

A client for [Redis](https://redis.io) and [Valkey](https://valkey.io), written
in Train over the `net` package: commands, pipelines, transactions, publish and
subscribe, Lua scripts and locks.

```
train add redis
```

**No TLS and no cluster mode** in this version. Keep the connection on a private
network or a local tunnel.

## A first program

```train
board redis;

fn run() -> Result<bool, String> {
    let mut c = redis.connect(redis.options(String.from("127.0.0.1"), 6379))?;
    c.set(String.from("greeting"), String.from("All aboard!"))?;
    match c.get(String.from("greeting"))? {
        Option.Some(v) => say(v),
        Option.None => say("not there"),
    }
    let visits = c.incr(String.from("visits"))?;
    say("visit {visits}");
    c.close();
    Result.Ok(true)
}

depart {
    match run() {
        Result.Ok(_) => {}
        Result.Err(why) => say(why),
    }
}
```

## Connecting

`redis.options(host, port)` gives an `Options` value. Change its fields, then
call `redis.connect(options)`.

| Field | Default | |
|---|---|---|
| `host`, `port` | as given | |
| `user`, `password` | empty | empty password: no `AUTH`; empty user: `default` |
| `db` | 0 | database number |
| `timeout_ms` | 5000 | limit for each reply; negative waits for ever |
| `resp3` | false | speak RESP3 (`HELLO 3`, Redis 6 or later) |
| `max_reply` | 64 MiB | most bytes one reply may hold |

`Client`: `connected()`, `close()`.

## Errors and reconnecting

Every call returns `Result<_, String>`. A message from the server starts with its
code (`WRONGTYPE ...`, `NOAUTH ...`); one from this package starts with
`redis:`. Passwords are not put into messages.

**A command is sent at most once.** If the network, the time limit or the
protocol fails, the connection is closed and the call returns an error saying the
command may or may not have run. The next call connects again (with the same
password and database). A connection that the server closed while idle is
usually noticed and replaced before anything is sent.

If the connection is lost during `watch` or an open `MULTI`, every command fails
until you call `unwatch()`, so the rest of a transaction cannot run unguarded.

## Any command

```train
board redis;

fn run(mut c: redis.Client) -> Result<bool, String> {
    let r = c.command(Vec.from([String.from("GETRANGE"), String.from("k"), String.from("0"), String.from("3")]))?;
    say(r.text());
    let words = redis.args(Vec.from([String.from("APPEND"), String.from("k")]));
    let mut binary = words;
    binary.push(Vec.from([0 as u8, 255]));
    c.command_bytes(binary)?;
    Result.Ok(true)
}

depart {}
```

- `command(words)`, `command_bytes(words)`, `command_wait(words, timeout_ms)`
  (for blocking commands). Arguments are sent with their lengths, so no value can
  inject a command. Do not build a command by splitting user text into words.
- `AUTH`, `HELLO`, `SELECT`, `RESET`, `QUIT`, the subscribe family, `MONITOR`,
  `SYNC` and `CLIENT REPLY` are refused: use `Options` or `subscriber`.
- `redis.args(words)` turns text arguments into byte arguments.

A `Reply` has `kind()`, `text()`, `bytes()`, `int()` (an `Option<i64>`),
`len()`, `item(i)`, `is_null()` and `is_error()`. Nested replies are read with
`item`, which copies that item. Maps are flat: key, value, key, value.

## Helpers

| | |
|---|---|
| Strings | `ping`, `get`, `get_bytes`, `mget`, `set`, `set_with(key, bytes, ttl_ms, condition)`, `incr`, `incr_by` |
| Keys | `del(keys)`, `exists`, `expire(key, seconds)`, `ttl`, `persist`, `key_type`, `keys(pattern, limit)` |
| Hashes | `hset`, `hget`, `hgetall`, `hdel(key, fields)`, `hincr_by` |
| Lists | `lpush`, `rpush`, `lpop`, `rpop`, `llen`, `lrange`, `blpop(keys, seconds)`, `brpop(keys, seconds)` |
| Sets | `sadd`, `srem`, `sismember`, `smembers`, `scard` |
| Sorted sets | `zadd(key, score, member)`, `zincr_by`, `zscore`, `zrank`, `zcard`, `zrem`, `zrange(key, start, stop)`, `zrange_with_scores` |
| Scanning | `scan(cursor, pattern, count)`, `hscan`, `sscan`, `zscan` (these take the key first) |

`condition` is `redis.Condition.Always`, `IfAbsent` (`NX`) or `IfExists` (`XX`);
`set_with` returns false when the condition kept it from writing. A `ttl_ms` of 0
means no expiry, and a plain `set` removes one. `ttl` gives -1 for no expiry and
-2 for no key. `hgetall` gives `redis.Pair { name, value }`, as do the blocking
pops (`name` is the list). `zrange_with_scores` gives
`redis.Scored { member, score }`. Helpers that return text fail on values that are
not UTF-8.

`keys` walks the whole database with `SCAN` (never the `KEYS` command) and gives
each key once. To do it in steps:

```train
board redis;

fn run(mut c: redis.Client) -> Result<bool, String> {
    let mut cursor = String.from("0");
    loop {
        let page = c.scan(cursor, String.from("user:*"), 100)?;
        for i in 0..page.items.len() { say(page.items[i]); }
        if page.done() { break; }
        cursor = page.cursor;
    }
    Result.Ok(true)
}

depart {}
```

As with the command itself, a key may appear twice across pages.

## Pipelines and transactions

```train
board redis;

fn run(mut c: redis.Client) -> Result<bool, String> {
    let mut p = redis.pipeline();
    p.add(Vec.from([String.from("INCR"), String.from("a")]));
    p.add(Vec.from([String.from("GET"), String.from("b")]));
    let replies = c.run(p)?;
    say(replies.item(0).text());

    // Optimistic locking: runs only if `stock` did not change.
    c.watch(Vec.from([String.from("stock")]))?;
    let mut tx = redis.pipeline();
    tx.add(Vec.from([String.from("DECR"), String.from("stock")]));
    if c.transaction(tx)?.is_null() { say("someone else was first; try again"); }
    Result.Ok(true)
}

depart {}
```

- `redis.pipeline()`, `add(words)`, `add_bytes(words)`, `len()`.
- `run(p)` gives an array with one reply per command. A failed command is an
  error item (`is_error()`); the others still ran.
- `transaction(p)` sends `MULTI`, the commands and `EXEC`. Null means a watched
  key changed. A command refused while queueing gives `Err` (`EXECABORT`) and
  nothing runs; one that fails while running is an error item.
- `watch(keys)`, `unwatch()`.

## Publish and subscribe

`publish(channel, message)` is on `Client`. Listening uses its own connection:

```train
board redis;

fn run() -> Result<bool, String> {
    let mut s = redis.subscriber(redis.options(String.from("127.0.0.1"), 6379))?;
    s.subscribe(Vec.from([String.from("news")]))?;
    loop {
        match s.next(30000) {
            Result.Err(why) => say(why),
            Result.Ok(m) => match m.event {
                redis.Event.Message => say("{m.channel}: {m.text()}"),
                redis.Event.Timeout => { s.ping()?; }
                redis.Event.Reconnected => say("reconnected; some messages may be lost"),
            },
        }
    }
    Result.Ok(true)
}

depart {
    match run() {
        Result.Ok(_) => {}
        Result.Err(why) => say(why),
    }
}
```

`subscriber(options)`, `subscribe`, `psubscribe`, `unsubscribe`, `punsubscribe`,
`ping`, `next(timeout_ms)`, `close`. A `Message` has `event`, `channel`,
`pattern`, `data` (bytes) and `text()`. After a lost connection `next` returns an
error once; the call after that connects, subscribes again and returns
`Reconnected`. In a real program, pause before retrying while the server is down.

## Scripts and locks

```train
board redis;

fn run(mut c: redis.Client) -> Result<bool, String> {
    let r = c.eval(String.from("return redis.call('incrby', KEYS[1], ARGV[1])"),
        Vec.from([String.from("n")]), Vec.from([String.from("5")]))?;
    say(r.text());

    match c.lock(String.from("lock:report"), 30000)? {
        Option.None => say("someone else has it"),
        Option.Some(held) => {
            // work, and call c.extend(held, 30000) before it runs out
            if !c.unlock(held)? { say("the lock had expired"); }
        }
    }
    Result.Ok(true)
}

depart {}
```

`lock(key, ttl_ms)` is `SET key token NX PX ttl` with a random 128-bit token;
`unlock` and `extend` act only while the key still holds that token. It is a
single-server lock (not Redlock): a failover or a pause longer than the TTL can
let two holders in. If `lock` returns an error, the key may have been set; it
goes away after the TTL.

## For tests and tools

`redis.encode(words)` gives the bytes of a command and `redis.decode(bytes)`
reads one reply.

## Limits

- No TLS, cluster, Sentinel, client-side caching or connection pool. One `Client`
  is for one thread.
- `net` has no connect time limit and no send time limit: an unreachable host
  takes as long as the operating system allows.
- A reply may nest 32 deep, hold 1,000,000 values and `max_reply` bytes; a line
  (status or error) 65,536 bytes. A pipeline's limits apply to each reply.
- Scores are read with the `json` package and can differ from the server's in
  the last digit.

## Tests

`train test` checks the protocol. The end-to-end program is in
`../examples/redis`; against the mock server:

```
cd ../examples/redis && train assemble
python3 ../../redis/tests/redis_loopback.py build/debug/redis-example
```

Against a real, **disposable** server (it disconnects all pub/sub clients, and
uses database 0 and 1 with keys starting `train-test:`):

```
./build/debug/redis-example HOST PORT [PASSWORD]
```

It exits 0 and prints `ALL OK`. Program arguments are not available on macOS.

## References

The [RESP specification](https://redis.io/docs/latest/develop/reference/protocol-spec/),
the [command reference](https://redis.io/docs/latest/commands/), the
[distributed lock pattern](https://redis.io/docs/latest/develop/clients/patterns/distributed-locks/),
and the behaviour of redis-py, node-redis, ioredis, go-redis and redis-rs. No
code was copied from them.

License: MIT.
