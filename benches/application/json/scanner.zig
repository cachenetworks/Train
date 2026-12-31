const std = @import("std");
extern "c" fn printf(format: [*:0]const u8, ...) c_int;

fn scan(s: []const u8) u64 {
    const n = s.len;
    var i: usize = 0;
    var total: u64 = 0;
    while (i < n) {
        const b = s[i];
        if (b == 34) {
            i += 1;
            while (i < n and s[i] != 34) {
                if (s[i] == 92) i += 1;
                total += s[i];
                i += 1;
            }
            i += 1;
        } else if (b >= 48 and b <= 57) {
            var number: u64 = 0;
            while (i < n and s[i] >= 48 and s[i] <= 57) {
                number = number * 10 + (@as(u64, s[i]) - 48);
                i += 1;
            }
            total += number;
        } else {
            i += 1;
        }
    }
    return total;
}

pub fn main() void {
    const data: []const u8 = @embedFile("input.json");
    var total: u64 = 0;
    for (0..500) |_| {
        std.mem.doNotOptimizeAway(data);
        total += scan(data);
    }
    _ = printf("%llu\n", @as(c_ulonglong, total));
}
