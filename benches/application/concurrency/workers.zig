const std = @import("std");
extern "c" fn printf(format: [*:0]const u8, ...) c_int;
const samples: u64 = 2000000;
const seeds = [_]u64{ 17, 31, 53, 89 };
fn analyse(seed: u64) u64 {
    var state = seed;
    var filtered: u64 = 0;
    var sum: u64 = 0;
    var alarms: u64 = 0;
    var i: u64 = 0;
    while (i < samples) : (i += 1) {
        state = (state * 109 + 1021) % 65536;
        const calibrated = (state * 113 + 37) / 128;
        filtered = (filtered * 7 + calibrated) / 8;
        const deviation = if (calibrated > filtered) calibrated - filtered else filtered - calibrated;
        if (deviation > 14000) alarms += 1;
        sum += deviation + filtered;
    }
    return sum + alarms * 1000003 + filtered;
}
fn all(out: *[4]u64) void {
    for (seeds, 0..) |seed, i| out[i] = analyse(seed);
}
fn one(seed: u64, out: *u64) void {
    out.* = analyse(seed);
}
pub fn main() !void {
    const cfg = @import("cfg");
    var out: [4]u64 = undefined;
    if (cfg.workers == 1) {
        const t = try std.Thread.spawn(.{}, all, .{&out});
        t.join();
    } else {
        var threads: [4]std.Thread = undefined;
        for (seeds, 0..) |seed, i| threads[i] = try std.Thread.spawn(.{}, one, .{ seed, &out[i] });
        for (threads) |t| t.join();
    }
    var total: u64 = 0;
    for (out) |value| total += value;
    _ = printf("%llu\n", total);
}
