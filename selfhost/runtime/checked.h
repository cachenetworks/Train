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
    } else {
        printf("%" PRId64 "\n", a);
    }
    return 0;
}
static inline I demand(I a, const char *message) {
    return a ? 0 : panic_train(message);
}

#include "strvec.h"
