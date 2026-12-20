// Exported entry points for the LLVM backend (selfhost/src/llvm.carriage).
// `checked.h` and `strvec.h` define the runtime as `static inline` functions;
// this translation unit gives each one an external `rt_` symbol so emitted IR
// can call it. Every wrapper takes and returns `I` (a 64-bit word), exactly as
// the C backend's generated code calls the originals. Build with
// -DTRAIN_STATS to print live and high-water object counts at exit.
#include "checked.h"

I rt_wadd(I a, I b, I w) { return wadd(a, b, (int)w); }
I rt_wsub(I a, I b, I w) { return wsub(a, b, (int)w); }
I rt_wmul(I a, I b, I w) { return wmul(a, b, (int)w); }
I rt_wquotient(I a, I b, I w) { return wquotient(a, b, (int)w); }
I rt_wremainder(I a, I b, I w) { return wremainder(a, b, (int)w); }
I rt_wless(I a, I b, I w) { return wless(a, b, (int)w); }
I rt_wless_eq(I a, I b, I w) { return wless_eq(a, b, (int)w); }
I rt_wconvert(I v, I from, I to) { return wconvert(v, (int)from, (int)to); }
I rt_display(I a, I kind) { return display(a, (int)kind); }
I rt_demand(I a, const char *message) { return demand(a, message); }

I rt_str_new(void) { return str_new(); }
I rt_str_free(I h) { return str_free(h); }
I rt_str_copy(I h) { return str_copy(h); }
I rt_str_len(I h) { return str_len(h); }
I rt_str_push_char(I h, I c) { return str_push_char(h, c); }
I rt_str_push_handle(I h, I s) { return str_push_handle(h, s); }
I rt_str_push_value(I h, I kind, I x) { return str_push_value(h, kind, x); }
I rt_str_equal(I a, I b) { return str_equal(a, b); }
I rt_str_say(I h) { return str_say(h); }
I rt_str_slice(I h, I a, I b) { return str_slice(h, a, b); }

I rt_vec_new(void) { return vec_new(); }
I rt_vec_free(I h) { return vec_free(h); }
I rt_vec_copy(I h) { return vec_copy(h); }
I rt_vec_len(I h) { return vec_len(h); }
I rt_vec_get(I h, I i) { return vec_get(h, i); }
I rt_vec_pushk(I h, I x, I ek) { return vec_pushk(h, x, ek); }
I rt_vec_set_own(I h, I i, I x, I ek) { return vec_set_own(h, i, x, ek); }
I rt_vec_pop(I h) { return vec_pop(h); }
I rt_vec_slice(I h, I a, I b) { return vec_slice(h, a, b); }

I rt_box_mem(const void *p, I n) { return box_mem(p, (size_t)n); }
I rt_box_free(I w) { box_free(w); return 0; }

void rt_set_hooks(I (*copy)(I, I), void (*drop)(I, I)) {
    train_copy_hook = copy;
    train_drop_hook = drop;
}
void rt_runtime_init(void) { train_runtime_init(); }
