# time

Clocks, timers, sleeping and UTC dates for Train.

```
train add time
```

```train
board time;

depart {
    say(time.now_iso());                 // 2026-12-22T10:05:09Z

    let t = time.timer();
    time.sleep_ms(250);
    say(t.elapsed_ms());                 // about 250

    let d = time.date(time.now());
    say(d.year);
    say(d.day_text());                   // 2026-12-22

    let p = time.parse_iso(String.from("2026-12-25T08:00:00+01:00"));
    if p.ok { say(p.unix - time.now()); }   // seconds until then
}
```

| Function | Result |
|---|---|
| `now()`, `now_ms()` | seconds and milliseconds since 1970 (UTC) |
| `ticks_ms()` | a clock that never jumps, for measuring |
| `timer()` | a stopwatch: `elapsed_ms()`, `reset()` |
| `sleep(seconds)`, `sleep_ms(ms)` | wait |
| `date(unix)` | a `Date`: `year`, `month`, `day`, `hour`, `minute`, `second`, `weekday` (0 is Sunday) |
| `unix(y, m, d, h, min, s)` | the other way |
| `Date.iso()`, `day_text()`, `clock_text()`, `unix()` | text and back |
| `now_iso()`, `parse_iso(text)` | ISO 8601 / RFC 3339 |

Every date is UTC; there are no time zones or local time. `parse_iso` reads
an offset such as `+02:00` and converts it.

Linux, macOS and Windows (Train 2.2.0 or later).

## Strict timestamps (0.1.2)

`parse_iso` is permissive: it rolls impossible dates over, ignores fractions and
accepts leap seconds. Use `parse_timestamp` for text you do not trust.

```train
board time;
depart {
    let t = time.parse_timestamp(String.from("2026-12-22T10:05:09.123+02:00"));
    assert(t.ok);
    assert(t.nanosecond == 123000000);
    assert(t.offset_minutes == 120);
    assert(time.date(t.unix).iso() == String.from("2026-12-22T08:05:09Z"));
}
```

`parse_timestamp` accepts a bounded RFC 3339 subset: four-digit Gregorian years
0001–9999, real month/day combinations, 24-hour times, T/t separators,
Z/z or known numeric HH:MM offsets (00:00 through 23:59), and optional 1–9
fractional digits. It converts to UTC Unix seconds and non-negative fractional
nanoseconds; for negative epochs, the whole second is the floor. Negative
offsets are negative minutes. Rejects unknown offset -00:00, leap second 60,
bare dates, spaces, trailing data, and precision beyond nanoseconds. It does
not require a time zone database or resolve daylight-saving rules.
