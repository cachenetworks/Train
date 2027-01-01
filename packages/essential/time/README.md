# time 0.1.2 (candidate)

Clocks, timers, sleeping, UTC date conversion, and strict timestamp parsing for
Train 2.5.13. This package extends the existing MIT-licensed Depot time 0.1.1
package, whose verified registry archive SHA-256 is
`84645b875222d5f178b1c1121127101f4ca06bd8d05a26744dfbb9ee8cfb626c`.
All existing source APIs remain unchanged, including permissive `parse_iso`,
which normalizes impossible calendar dates, ignores fractions and accepts leap
seconds. Use the new `parse_timestamp` when accepting untrusted timestamps.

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

The new parser accepts a bounded RFC 3339 subset: four-digit Gregorian years
0001–9999, real month/day combinations, 24-hour times, T/t separators,
Z/z or known numeric HH:MM offsets (00:00 through 23:59), and optional 1–9
fractional digits. It converts to UTC Unix seconds and non-negative fractional
nanoseconds; for negative epochs, the whole second is the floor. Negative
offsets are negative minutes. Rejects unknown offset -00:00, leap second 60,
bare dates, spaces, trailing data, and precision beyond nanoseconds. It does
not require a time zone database or resolve daylight-saving rules.

Other existing APIs: `now`, `now_ms`, `ticks_ms`, `sleep`, `sleep_ms`,
`timer`, `date`, `unix`, `now_iso`, `Date.iso/day_text/clock_text/unix`,
and `parse_iso`. The downloaded libc dependency is required for clocks/sleep,
but the timestamp calculation is pure Train. Verified Linux native and clang;
other platforms not tested here. Local Depot only, not a public release.
