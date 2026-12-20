// Owned, growable String for the experimental Train emitter. A String is an
// `I` handle into a heap table, so the scalar backend can treat it like any
// other `I` value. The emitter frees an object when its owner leaves scope or
// is overwritten (`str_free`, `vec_free`, `box_free`); a freed slot joins an
// intrusive free list (its `len` holds the next free index, its `cap` is -1)
// and is reused by the next allocation, so a loop that allocates uses bounded
// memory. Freeing the handle -1 is a no-op (the emitter writes -1 into a moved
// owner); freeing a dead slot again, or using one, panics. Allocation failure
// exits with status 101. Build with -DTRAIN_STATS to print live and high-water
// object counts at exit (a leak and double-free check for tests).
#include <string.h>

typedef struct { I len; I cap; unsigned char *bytes; } SObj;
static SObj *sv_table;
static I sv_count;
static I sv_cap;
static I sv_head = -1;
static I sv_live;
static I vv_head = -1;
static I vv_live;
static I box_live;
// Hooks the emitter installs so a Vec can copy and drop struct/enum elements.
static I (*train_copy_hook)(I, I);
static void (*train_drop_hook)(I, I);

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
    sv_live += 1;
    if (sv_head >= 0) {
        I h = sv_head;
        SObj *r = &sv_table[h];
        sv_head = r->len;
        r->len = 0; r->cap = 0; r->bytes = NULL;
        return h;
    }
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
    if (sv_table[h].cap == -1) { panic_train("use of a freed String"); }
    return &sv_table[h];
}

static I str_free(I h) {
    if (h == -1) return 0;
    SObj *o = sv_obj(h);
    free(o->bytes);
    o->bytes = NULL;
    o->cap = -1;
    o->len = sv_head;
    sv_head = h;
    sv_live -= 1;
    return 0;
}

static I str_copy(I h) {
    I n = sv_obj(h)->len;
    I r = sv_handle();
    if (n > 0) {
        SObj *dst = sv_obj(r);
        dst->bytes = sv_grow(dst->bytes, &dst->cap, n);
        memcpy(dst->bytes, sv_obj(h)->bytes, (size_t)n);
        dst->len = n;
    }
    return r;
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
typedef struct { I len; I cap; I *data; I ek; } VObj;
static VObj *vv_table;
static I vv_count;
static I vv_cap;

static I vec_new(void) {
    vv_live += 1;
    if (vv_head >= 0) {
        I h = vv_head;
        VObj *r = &vv_table[h];
        vv_head = r->len;
        r->len = 0; r->cap = 0; r->data = NULL; r->ek = 0;
        return h;
    }
    if (vv_count == vv_cap) {
        I next = vv_cap < 16 ? 16 : vv_cap * 2;
        if ((size_t)next > SIZE_MAX / sizeof(VObj)) sv_fail();
        VObj *grown = (VObj *)realloc(vv_table, (size_t)next * sizeof(VObj));
        if (!grown) sv_fail();
        vv_table = grown;
        vv_cap = next;
    }
    VObj *o = &vv_table[vv_count];
    o->len = 0; o->cap = 0; o->data = NULL; o->ek = 0;
    return vv_count++;
}

static VObj *vec_obj(I h) {
    if (h < 0 || h >= vv_count) { panic_train("vec handle out of range"); }
    if (vv_table[h].cap == -1) { panic_train("use of a freed Vec"); }
    return &vv_table[h];
}

// Element kind `ek`: 3 a String handle, 1000 and up a boxed struct or enum,
// 1000000 and up a nested Vec handle, anything else a plain word. Set by the
// first push.
static I vec_free(I h);
static I vec_copy(I h);
static void vec_drop_elem(I ek, I w) {
    if (ek == 3) str_free(w);
    else if (ek >= 1000000) vec_free(w);
    else if (ek >= 1000) {
        if (!train_drop_hook) panic_train("missing drop hook");
        train_drop_hook(ek, w);
    }
}

static I vec_copy_elem(I ek, I w) {
    if (ek == 3) return str_copy(w);
    if (ek >= 1000000) return vec_copy(w);
    if (ek >= 1000) {
        if (!train_copy_hook) panic_train("missing copy hook");
        return train_copy_hook(ek, w);
    }
    return w;
}

static I vec_free(I h) {
    if (h == -1) return 0;
    VObj *o = vec_obj(h);
    I n = o->len, ek = o->ek;
    for (I i = 0; i < n; i += 1) vec_drop_elem(ek, vv_table[h].data[i]);
    o = &vv_table[h];
    free(o->data);
    o->data = NULL;
    o->cap = -1;
    o->len = vv_head;
    vv_head = h;
    vv_live -= 1;
    return 0;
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

// `vec_push` that also records the element kind `ek`.
static I vec_pushk(I h, I x, I ek) {
    vec_obj(h)->ek = ek;
    return vec_push(h, x);
}

// Overwrite element i with an owned word, dropping the old element.
static I vec_set_own(I h, I i, I x, I ek) {
    VObj *o = vec_obj(h);
    if (i < 0 || i >= o->len) { panic_train("vec index out of range"); }
    o->ek = ek;
    I old = o->data[i];
    o->data[i] = x;
    vec_drop_elem(ek, old);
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
    if (a < 0 || b < a || b > n) { panic_train("slice out of bounds"); }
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

// `v.slice(a, b)`: a read-only snapshot, a fresh Vec holding deep copies of
// elements a..b.
static I vec_slice(I h, I a, I b) {
    I n = vec_obj(h)->len;
    if (a < 0 || b < a || b > n) { panic_train("slice out of bounds"); }
    I ek = vv_table[h].ek;
    I r = vec_new();
    vv_table[r].ek = ek;
    if (b > a) {
        if ((size_t)(b - a) > SIZE_MAX / sizeof(I)) sv_fail();
        I *data = (I *)malloc((size_t)(b - a) * sizeof(I));
        if (!data) sv_fail();
        vv_table[r].data = data;
        vv_table[r].cap = b - a;
        for (I i = a; i < b; i += 1) {
            data[i - a] = vec_copy_elem(ek, vv_table[h].data[i]);
            vv_table[r].len = i - a + 1;
        }
    }
    return r;
}

static I vec_copy(I h) { return vec_slice(h, 0, vec_obj(h)->len); }

// Copy a struct or enum value to the heap so a Vec can hold it in one `I`.
static I box_mem(const void *p, size_t n) {
    void *m = malloc(n);
    if (!m) sv_fail();
    box_live += 1;
    memcpy(m, p, n);
    return (I)(intptr_t)m;
}
static void box_free(I w) {
    free((void *)(intptr_t)w);
    box_live -= 1;
}

static void train_stats_report(void) {
    fprintf(stderr, "train-stats: live strings=%" PRId64 " vecs=%" PRId64 " boxes=%" PRId64
            " high strings=%" PRId64 " vecs=%" PRId64 "\n",
            (int64_t)sv_live, (int64_t)vv_live, (int64_t)box_live, (int64_t)sv_count, (int64_t)vv_count);
}

static void train_runtime_init(void) {
#ifdef TRAIN_STATS
    atexit(train_stats_report);
#endif
}
