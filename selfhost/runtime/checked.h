// C11 scalar operations for the experimental Train emitter. Never perform
// a signed operation until its mathematical result is known to fit.
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
#include <inttypes.h>

typedef int64_t I;

static inline I panic_train(const char *reason) {
    fprintf(stderr, "train: panic: %s\n", reason);
    exit(101);
}
static inline I add(I a, I b) {
    if ((b > 0 && a > INT64_MAX - b) || (b < 0 && a < INT64_MIN - b))
        return panic_train("attempt to add with overflow");
    return a + b;
}
static inline I sub(I a, I b) {
    if ((b > 0 && a < INT64_MIN + b) || (b < 0 && a > INT64_MAX + b))
        return panic_train("attempt to subtract with overflow");
    return a - b;
}
static inline I mul(I a, I b) {
    if (a > 0 ? (b > INT64_MAX / a || b < INT64_MIN / a)
              : a < 0 && (b > 0 ? a < INT64_MIN / b : b < INT64_MAX / a))
        return panic_train("attempt to multiply with overflow");
    return a * b;
}
static inline I quotient(I a, I b) {
    if (b == 0) return panic_train("attempt to divide by zero");
    if (a == INT64_MIN && b == -1) return panic_train("attempt to divide with overflow");
    return a / b;
}
static inline I remainder_train(I a, I b) {
    if (b == 0) return panic_train("attempt to calculate the remainder with a divisor of zero");
    if (a == INT64_MIN && b == -1) return panic_train("attempt to calculate the remainder with overflow");
    return a % b;
}
// Width-aware checked arithmetic. Every integer is held in an `I`: signed and
// narrow unsigned values as their mathematical value, `u64` as its bit pattern.
// A width code `w` is the checker's type code: 4 i8, 5 i16, 6 i32, 7 i64,
// 8 u8, 9 u16, 10 u32, 11 u64. Each operation panics exactly when the result
// does not fit the width, as trainc does.
static inline I w_min(int w) {
    switch (w) {
    case 4: return INT8_MIN;
    case 5: return INT16_MIN;
    case 6: return INT32_MIN;
    case 7: return INT64_MIN;
    default: return 0;
    }
}
static inline I w_max(int w) {
    switch (w) {
    case 4: return INT8_MAX;
    case 5: return INT16_MAX;
    case 6: return INT32_MAX;
    case 7: return INT64_MAX;
    case 8: return UINT8_MAX;
    case 9: return UINT16_MAX;
    case 10: return UINT32_MAX;
    default: return (I)UINT64_MAX;
    }
}
static inline I wadd(I a, I b, int w) {
    if (w == 7) return add(a, b);
    if (w == 11) {
        uint64_t r = (uint64_t)a + (uint64_t)b;
        if (r < (uint64_t)a) return panic_train("attempt to add with overflow");
        return (I)r;
    }
    I r = a + b;
    if (r < w_min(w) || r > w_max(w)) return panic_train("attempt to add with overflow");
    return r;
}
static inline I wsub(I a, I b, int w) {
    if (w == 7) return sub(a, b);
    if (w == 11) {
        if ((uint64_t)a < (uint64_t)b) return panic_train("attempt to subtract with overflow");
        return (I)((uint64_t)a - (uint64_t)b);
    }
    I r = a - b;
    if (r < w_min(w) || r > w_max(w)) return panic_train("attempt to subtract with overflow");
    return r;
}
static inline I wmul(I a, I b, int w) {
    if (w == 7) return mul(a, b);
    if (w == 11) {
        uint64_t x = (uint64_t)a, y = (uint64_t)b;
        if (x != 0 && y > UINT64_MAX / x) return panic_train("attempt to multiply with overflow");
        return (I)(x * y);
    }
    if (w >= 8) {
        // Two values below 2^32 multiply to below 2^64, so unsigned math is exact.
        uint64_t p = (uint64_t)a * (uint64_t)b;
        if (p > (uint64_t)w_max(w)) return panic_train("attempt to multiply with overflow");
        return (I)p;
    }
    I r = a * b; // |a|, |b| <= 2^31, so the product fits in 64 bits
    if (r < w_min(w) || r > w_max(w)) return panic_train("attempt to multiply with overflow");
    return r;
}
static inline I wquotient(I a, I b, int w) {
    if (w == 11) {
        if (b == 0) return panic_train("attempt to divide by zero");
        return (I)((uint64_t)a / (uint64_t)b);
    }
    if (b == 0) return panic_train("attempt to divide by zero");
    if (a == w_min(w) && b == -1 && w <= 7) return panic_train("attempt to divide with overflow");
    return a / b;
}
static inline I wremainder(I a, I b, int w) {
    if (w == 11) {
        if (b == 0) return panic_train("attempt to calculate the remainder with a divisor of zero");
        return (I)((uint64_t)a % (uint64_t)b);
    }
    if (b == 0) return panic_train("attempt to calculate the remainder with a divisor of zero");
    if (a == w_min(w) && b == -1 && w <= 7) return panic_train("attempt to calculate the remainder with overflow");
    return a % b;
}
// Comparison: only `u64` needs an unsigned view of its bit pattern.
static inline I wless(I a, I b, int w) {
    return w == 11 ? (uint64_t)a < (uint64_t)b : a < b;
}
static inline I wless_eq(I a, I b, int w) {
    return w == 11 ? (uint64_t)a <= (uint64_t)b : a <= b;
}
// Checked `as`. `from` and `to` are width codes, plus 1 for `bool` and 2 for
// `char` (both held as small non-negative values). Panics unless the value fits.
static inline I wconvert(I v, int from, int to) {
    if (to == 2) {
        if (from == 8) return v;
        uint64_t c = (uint64_t)v;
        if (c > 0x10FFFF || (c >= 0xD800 && c < 0xE000))
            return panic_train("invalid Unicode scalar in `as` conversion");
        return v;
    }
    if (from == 11) {
        if (to != 11 && (uint64_t)v > (uint64_t)w_max(to))
            return panic_train("value out of range in `as` conversion");
        return v;
    }
    if (to == 11) {
        if (v < 0) return panic_train("value out of range for `u64` in `as` conversion");
        return v;
    }
    if (v < w_min(to) || v > w_max(to)) return panic_train("value out of range in `as` conversion");
    return v;
}
static inline I display(I a, int kind) {
    if (kind == 1) {
        puts(a ? "true" : "false");
    } else if (kind == 2) {
        uint32_t c = (uint32_t)a;
        if (c < 0x80) {
            putchar((int)c);
        } else if (c < 0x800) {
            putchar((int)(0xC0 | (c >> 6)));
            putchar((int)(0x80 | (c & 0x3F)));
        } else if (c < 0x10000) {
            putchar((int)(0xE0 | (c >> 12)));
            putchar((int)(0x80 | ((c >> 6) & 0x3F)));
            putchar((int)(0x80 | (c & 0x3F)));
        } else {
            putchar((int)(0xF0 | (c >> 18)));
            putchar((int)(0x80 | ((c >> 12) & 0x3F)));
            putchar((int)(0x80 | ((c >> 6) & 0x3F)));
            putchar((int)(0x80 | (c & 0x3F)));
        }
        putchar('\n');
    } else if (kind == 111) {
        printf("%" PRIu64 "\n", (uint64_t)a);
    } else {
        printf("%" PRId64 "\n", a);
    }
    return 0;
}
static inline I demand(I a, const char *message) {
    return a ? 0 : panic_train(message);
}

#include "strvec.h"
