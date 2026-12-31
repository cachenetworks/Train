const std = @import("std");
const Record = struct { stamp: u64, customer: u64, amount: u64, sequence: u64 };
const List = std.ArrayList(Record);
const alloc = std.heap.c_allocator;
extern "c" fn printf(format: [*:0]const u8, ...) c_int;
fn before(a: Record, b: Record) bool {
    if (a.stamp != b.stamp) return a.stamp < b.stamp;
    return a.customer < b.customer;
}
fn sorted(v: List) !List {
    var from = v;
    errdefer from.deinit(alloc);
    const n = from.items.len;
    var run: usize = 1;
    while (run < n) : (run *= 2) {
        var to: List = .empty;
        errdefer to.deinit(alloc);
        var start: usize = 0;
        while (start < n) {
            const mid = @min(start + run, n);
            const end = @min(mid + run, n);
            var a = start;
            var b = mid;
            while (a < mid or b < end) {
                if (b == end or (a < mid and !before(from.items[b], from.items[a]))) {
                    try to.append(alloc, from.items[a]);
                    a += 1;
                } else {
                    try to.append(alloc, from.items[b]);
                    b += 1;
                }
            }
            start = end;
        }
        from.deinit(alloc);
        from = to;
    }
    return from;
}
pub fn main() !void {
    const n: u64 = 250000;
    var records: List = .empty;
    var state: u64 = 12345;
    var i: u64 = 0;
    while (i < n) : (i += 1) {
        state = (state * 48271) % 2147483647;
        const stamp = state % 4096;
        state = (state * 48271) % 2147483647;
        const customer = state % 97;
        state = (state * 48271) % 2147483647;
        const amount = state % 100000;
        records.append(alloc, .{ .stamp = stamp, .customer = customer, .amount = amount, .sequence = i }) catch |err| {
            records.deinit(alloc);
            return err;
        };
    }
    var output = try sorted(records);
    defer output.deinit(alloc);
    var checksum: u64 = 0;
    var violations: u64 = 0;
    var idx: usize = 0;
    while (idx < output.items.len) : (idx += 1) {
        const r = output.items[idx];
        if (idx > 0) {
            const p = output.items[idx - 1];
            if (before(r, p) or (r.stamp == p.stamp and r.customer == p.customer and r.sequence < p.sequence)) {
                violations += 1;
            }
        }
        checksum = (checksum * 131 + r.stamp * 7 + r.customer * 11 + r.amount * 13 + r.sequence) % 1000000007;
    }
    _ = printf("%llu %llu %llu\n", @as(c_ulonglong, idx), @as(c_ulonglong, checksum), @as(c_ulonglong, violations));
}
