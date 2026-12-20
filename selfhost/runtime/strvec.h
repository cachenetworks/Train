// Owned, growable String for the experimental Train emitter. A String is an
// `I` handle into a heap table, so the scalar backend can treat it like any
// other `I` value. Objects are never individually freed; the process exits and
// the OS reclaims everything. Allocation failure exits with status 101.
#include <string.h>

typedef struct { I len; I cap; unsigned char *bytes; } SObj;
static SObj *sv_table;
static I sv_count;
static I sv_cap;

static I sv_fail(void) {
    fputs("train: panic: allocation failed\n", stderr);
    exit(101);
}

static unsigned char *sv_grow(unsigned char *data, I *cap, I need) {
    I next = *cap < 16 ? 16 : *cap;
    while (next < need) {
        if (next > INT64_MAX / 2) sv_fail();
        next *= 2;
    }
    if ((size_t)next > SIZE_MAX) sv_fail();
    void *grown = realloc(data, (size_t)next);
    if (!grown) sv_fail();
    *cap = next;
    return (unsigned char *)grown;
}

static I sv_handle(void) {
    if (sv_count == sv_cap) {
        I next = sv_cap < 16 ? 16 : sv_cap * 2;
        if ((size_t)next > SIZE_MAX / sizeof(SObj)) sv_fail();
        SObj *grown = (SObj *)realloc(sv_table, (size_t)next * sizeof(SObj));
        if (!grown) sv_fail();
        sv_table = grown;
        sv_cap = next;
    }
    SObj *o = &sv_table[sv_count];
    o->len = 0; o->cap = 0; o->bytes = NULL;
    return sv_count++;
}

static SObj *sv_obj(I h) {
    if (h < 0 || h >= sv_count) { panic_train("string handle out of range"); }
    return &sv_table[h];
}

static I str_new(void) { return sv_handle(); }

static I str_push_byte(I h, I c) {
    SObj *o = sv_obj(h);
    if (o->len + 1 > o->cap) o->bytes = sv_grow(o->bytes, &o->cap, o->len + 1);
    o->bytes[o->len++] = (unsigned char)c;
    return 0;
}

// Append one Unicode scalar as UTF-8.
static I str_push_char(I h, I cp) {
    uint32_t c = (uint32_t)cp;
    if (c < 0x80) {
        str_push_byte(h, (I)c);
    } else if (c < 0x800) {
        str_push_byte(h, (I)(0xC0 | (c >> 6)));
        str_push_byte(h, (I)(0x80 | (c & 0x3F)));
    } else if (c < 0x10000) {
        str_push_byte(h, (I)(0xE0 | (c >> 12)));
        str_push_byte(h, (I)(0x80 | ((c >> 6) & 0x3F)));
        str_push_byte(h, (I)(0x80 | (c & 0x3F)));
    } else {
        str_push_byte(h, (I)(0xF0 | (c >> 18)));
        str_push_byte(h, (I)(0x80 | ((c >> 12) & 0x3F)));
        str_push_byte(h, (I)(0x80 | ((c >> 6) & 0x3F)));
        str_push_byte(h, (I)(0x80 | (c & 0x3F)));
    }
    return 0;
}

static I str_len(I h) { return sv_obj(h)->len; }

// Append the bytes of src to h. src may equal h; its bytes are read after
// any growth of the destination.
static I str_push_handle(I h, I src) {
    I n = sv_obj(src)->len;
    SObj *o = sv_obj(h);
    if (n > 0) {
        if (o->len + n > o->cap) o->bytes = sv_grow(o->bytes, &o->cap, o->len + n);
        memcpy(o->bytes + o->len, sv_obj(src)->bytes, (size_t)n);
    }
    o->len += n;
    return 0;
}

static I str_push_cstr(I h, const char *text) {
    I n = (I)strlen(text);
    SObj *o = sv_obj(h);
    if (n > 0) {
        if (o->len + n > o->cap) o->bytes = sv_grow(o->bytes, &o->cap, o->len + n);
        memcpy(o->bytes + o->len, text, (size_t)n);
    }
    o->len += n;
    return 0;
}

// Append a scalar value formatted the way `say` prints it: 0 integer,
// 1 bool, 2 char, 3 another String.
static I str_push_value(I h, I kind, I x) {
    if (kind == 3) return str_push_handle(h, x);
    if (kind == 2) return str_push_char(h, x);
    if (kind == 1) return str_push_cstr(h, x ? "true" : "false");
    char digits[32];
    if (kind == 111) snprintf(digits, sizeof digits, "%" PRIu64, (uint64_t)x);
    else snprintf(digits, sizeof digits, "%" PRId64, (int64_t)x);
    return str_push_cstr(h, digits);
}

static I str_equal(I a, I b) {
    SObj *x = sv_obj(a), *y = sv_obj(b);
    return x->len == y->len && (x->len == 0 || memcmp(x->bytes, y->bytes, (size_t)x->len) == 0);
}

// Print the string followed by a newline (text mode turns '\n' into the
// platform line ending, matching `say` for scalars).
static I str_say(I h) {
    SObj *o = sv_obj(h);
    if (o->len > 0 && fwrite(o->bytes, 1, (size_t)o->len, stdout) != (size_t)o->len) exit(102);
    if (putchar('\n') == EOF) exit(102);
    return 0;
}

// Owned, growable Vec. Each element is one `I` (an integer, a bool, a char
// code point, or a String handle); the backend tracks the element's display
// kind, the runtime stores raw `I`s. A Vec is itself an `I` handle into a
// parallel table, like a String.
typedef struct { I len; I cap; I *data; } VObj;
static VObj *vv_table;
static I vv_count;
static I vv_cap;

static I vec_new(void) {
    if (vv_count == vv_cap) {
        I next = vv_cap < 16 ? 16 : vv_cap * 2;
        if ((size_t)next > SIZE_MAX / sizeof(VObj)) sv_fail();
        VObj *grown = (VObj *)realloc(vv_table, (size_t)next * sizeof(VObj));
        if (!grown) sv_fail();
        vv_table = grown;
        vv_cap = next;
    }
    VObj *o = &vv_table[vv_count];
    o->len = 0; o->cap = 0; o->data = NULL;
    return vv_count++;
}

static VObj *vec_obj(I h) {
    if (h < 0 || h >= vv_count) { panic_train("vec handle out of range"); }
    return &vv_table[h];
}

static I vec_len(I h) { return vec_obj(h)->len; }

static I vec_push(I h, I x) {
    VObj *o = vec_obj(h);
    if (o->len + 1 > o->cap) {
        I next = o->cap < 8 ? 8 : o->cap;
        while (next < o->len + 1) {
            if (next > INT64_MAX / 2) sv_fail();
            next *= 2;
        }
        if ((size_t)next > SIZE_MAX / sizeof(I)) sv_fail();
        I *grown = (I *)realloc(o->data, (size_t)next * sizeof(I));
        if (!grown) sv_fail();
        o->data = grown;
        o->cap = next;
    }
    o->data[o->len++] = x;
    return 0;
}

static void sv_oob(I len) {
    char msg[96];
    snprintf(msg, sizeof msg, "index out of bounds: the length is %lld", (long long)len);
    panic_train(msg);
}

static I vec_get(I h, I i) {
    VObj *o = vec_obj(h);
    if (i < 0 || i >= o->len) { sv_oob(o->len); }
    return o->data[i];
}

static I vec_set(I h, I i, I x) {
    VObj *o = vec_obj(h);
    if (i < 0 || i >= o->len) { sv_oob(o->len); }
    o->data[i] = x;
    return 0;
}

static I vec_pop(I h) {
    VObj *o = vec_obj(h);
    if (o->len <= 0) { panic_train("pop from empty vector"); }
    o->len -= 1;
    return o->data[o->len];
}

// `s.slice(a, b)`: a new String holding bytes a..b. Panics unless
// 0 <= a <= b <= len and neither offset splits a UTF-8 character.
static I str_slice(I h, I a, I b) {
    I n = sv_obj(h)->len;
    if (a < 0 || b < a || b > n) { panic_train("slice out of range"); }
    const unsigned char *bytes = sv_obj(h)->bytes;
    if ((a < n && (bytes[a] & 0xC0) == 0x80) || (b < n && (bytes[b] & 0xC0) == 0x80)) {
        panic_train("invalid UTF-8 boundary");
    }
    I r = str_new();
    SObj *src = sv_obj(h);
    SObj *dst = sv_obj(r);
    if (b > a) {
        dst->bytes = sv_grow(dst->bytes, &dst->cap, b - a);
        memcpy(dst->bytes, src->bytes + a, (size_t)(b - a));
        dst->len = b - a;
    }
    return r;
}

// `v.slice(a, b)`: a read-only snapshot, a fresh Vec holding elements a..b.
// Elements are copied as `I` words; owned elements (Strings, boxed structs)
// are shared, which is safe because the backend never mutates them in place.
static I vec_slice(I h, I a, I b) {
    I n = vec_obj(h)->len;
    if (a < 0 || b < a || b > n) { panic_train("slice out of range"); }
    I r = vec_new();
    VObj *src = vec_obj(h);
    VObj *dst = vec_obj(r);
    if (b > a) {
        if ((size_t)(b - a) > SIZE_MAX / sizeof(I)) sv_fail();
        dst->data = (I *)malloc((size_t)(b - a) * sizeof(I));
        if (!dst->data) sv_fail();
        memcpy(dst->data, src->data + a, (size_t)(b - a) * sizeof(I));
        dst->len = b - a;
        dst->cap = b - a;
    }
    return r;
}

// Copy a struct or enum value to the heap so a Vec can hold it in one `I`.
static I box_mem(const void *p, size_t n) {
    void *m = malloc(n);
    if (!m) sv_fail();
    memcpy(m, p, n);
    return (I)(intptr_t)m;
}
