#ifndef TRAIN_BOOT_RT
#define TRAIN_BOOT_RT
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef int64_t I;
static I memory[1400000];
I bt_fail(I line,I start,I end,const char *msg) {
    fprintf(stderr,"line %lld, bytes %lld..%lld: %s\n",(long long)line,(long long)start,(long long)end,msg);
    exit(101);
}
static I bounds(I x,I n) {
    if(x<0 || x>=n) {
        fprintf(stderr,"train: panic: index out of bounds: the length is %lld but the index is %lld\n",
                (long long)n,(long long)x);
        exit(101);
    }
    return x;
}
I bt_get(I x){return memory[bounds(x,1400000)];}
I bt_set(I x,I v){memory[bounds(x,1400000)]=v;return 0;}
I bt_read(void){int x=getchar();if(ferror(stdin))exit(102);return x;}
I bt_module(void){
    static FILE *file;
    static int done;
    if(done)return -1;
    if(!file){
        const char *path=getenv("TRAIN_BOOT_MODULE");
        if(!path || !(file=fopen(path,"rb")))return bt_fail(0,0,0,"missing module file");
    }
    int c=fgetc(file);
    if(ferror(file))exit(102);
    if(c==EOF){fclose(file);done=1;}
    return c;
}
I bt_text(const char *s){if(fputs(s,stdout)<0)exit(102);return 0;}
I bt_num(I x){if(printf("%lld",(long long)x)<0)exit(102);return 0;}
I bt_byte(I x){if(putchar((int)bounds(x,256))==EOF)exit(102);return 0;}
I bt_equal(I start,I end,const char *s){
    if(start<0 || end<start || end>1400000 || (size_t)(end-start)!=strlen(s))return 0;
    while(start<end)if(memory[start++]!=(unsigned char)*s++)return 0;
    return 1;
}
#ifdef GENERATED
#include <ctype.h>
#include <limits.h>
static const char *literals[200000];
static I literal_count;
static I text_id(const char *s) {
    for (I i=0;i<literal_count;i++) if(literals[i]==s) return i;
    literals[bounds(literal_count,200000)] = s;
    return literal_count++;
}
static const char *text_at(I i) { return literals[bounds(i,literal_count)]; }
static I imported(I id,I a,I b) {
    switch(id) {
    case 1: if (a!=INT_MIN) return abs((int)a); break;
    case 2: if (a==EOF || (a>=0 && a<=UCHAR_MAX)) return isdigit((int)a); break;
    case 3: return (I)strlen(text_at(a));
    case 4: {
        long n=strtol(text_at(a),NULL,10);
        if (n>=INT_MIN && n<=INT_MAX) return n;
        break;
    }
    case 5:return strcmp(text_at(a),text_at(b));
    }
    return bt_fail(0,0,0,"invalid foreign argument");
}
// Signed type tags denote the width. Negative tags denote unsigned values.
// The carrier preserves all 64 bits, including the upper half of u64.
typedef __int128 Wide;
static Wide widen(I type, I value) {
    return type < 0 ? (Wide)(uint64_t)value : (Wide)value;
}
static int fits(I type, Wide x) {
    if (type < 0) return x >= 0 && x < ((Wide)1 << -type);
    Wide limit = (Wide)1 << (type - 1);
    return x >= -limit && x < limit;
}
static I convert(I from, I to, I x) {
    Wide value = widen(from,x);
    if (!fits(to,value)) {
        fprintf(stderr,"train: panic: value out of range for `%c%lld` in `as` conversion\n",
                to < 0 ? 'u' : 'i', (long long)(to < 0 ? -to : to));
        exit(101);
    }
    return (I)value;
}
static I calc(I type, I op, I lhs, I rhs) {
    Wide a = widen(type,lhs), b = widen(type,rhs), r;
    const char *action = "negate";
    switch (op) {
    case 43: action="add"; r=a+b; break;
    case 45: action="subtract"; r=a-b; break;
    case 42:
        action="multiply";
        if (__builtin_mul_overflow(a,b,&r)) goto overflow;
        break;
    case 47: case 37:
        action=op==47 ? "divide" : "calculate the remainder";
        if (!b) {
            fputs(op==47 ? "train: panic: attempt to divide by zero\n" :
                           "train: panic: attempt to calculate the remainder with a divisor of zero\n", stderr);
            exit(101);
        }
        if (!fits(type,a/b)) goto overflow;
        r=op==47 ? a/b : a%b;
        break;
    case 60:return a<b; case 62:return a>b; case 256:return a==b; case 257:return a!=b;
    case 258:return a<=b; case 259:return a>=b;
    case 260:r=-b;break;
    default:abort();
    }
    if (fits(type,r)) return (I)r;
overflow:
    fprintf(stderr,"train: panic: attempt to %s with overflow\n", action);
    exit(101);
}
// Owned String and Vec values. A value is a handle into heap_table. Generated
// code copies an owned value when it reads a place, so each handle has one
// owner. Objects are not released before exit; ownership checking will
// enable freeing later. Allocation failure and bounds failures exit 101.
typedef struct { I len; I cap; unsigned char *bytes; I *items; } Owned;
static Owned *heap_table;
static I heap_count, heap_cap;

static void heap_fail(void) {
    fputs("train: panic: allocation failed\n",stderr);
    exit(101);
}

static void *heap_grow(void *data, I *cap, I need, size_t size) {
    I next = *cap < 16 ? 16 : *cap;
    while (next < need) {
        if (next > INT64_MAX / 2) heap_fail();
        next *= 2;
    }
    if ((size_t)next > SIZE_MAX / size) heap_fail();
    void *grown = realloc(data, (size_t)next * size);
    if (!grown) heap_fail();
    *cap = next;
    return grown;
}

static I heap_new(void) {
    if (heap_count == heap_cap) {
        if (heap_cap > INT64_MAX / 2) heap_fail();
        I next = heap_cap < 16 ? 16 : heap_cap * 2;
        if ((size_t)next > SIZE_MAX / sizeof(Owned)) heap_fail();
        Owned *grown = realloc(heap_table, (size_t)next * sizeof(Owned));
        if (!grown) heap_fail();
        heap_table = grown;
        heap_cap = next;
    }
    Owned *o = &heap_table[heap_count];
    o->len = 0; o->cap = 0; o->bytes = NULL; o->items = NULL;
    return heap_count++;
}

static Owned *heap_obj(I h) { return &heap_table[bounds(h,heap_count)]; }

static I str_new(void) { return heap_new(); }

static I str_from(const char *text) {
    I h = heap_new();
    I n = (I)strlen(text);
    Owned *o = heap_obj(h);
    if (n > 0) { o->bytes = heap_grow(NULL, &o->cap, n, 1); memcpy(o->bytes, text, (size_t)n); }
    o->len = n;
    return h;
}

static I str_clone(I src) {
    I h = heap_new();
    Owned *s = heap_obj(src), *d = heap_obj(h);
    I n = s->len;
    if (n > 0) { d->bytes = heap_grow(NULL, &d->cap, n, 1); memcpy(d->bytes, s->bytes, (size_t)n); }
    d->len = n;
    return h;
}

static I str_len(I h) { return heap_obj(h)->len; }

static I str_push_text(I h, const char *text) {
    I n = (I)strlen(text);
    Owned *o = heap_obj(h);
    if (n > 0) {
        if (o->len > INT64_MAX - n) heap_fail();
        if (o->len + n > o->cap) o->bytes = heap_grow(o->bytes, &o->cap, o->len + n, 1);
        memcpy(o->bytes + o->len, text, (size_t)n);
    }
    o->len += n;
    return 0;
}

static I str_push_byte(I h, I c) {
    Owned *o = heap_obj(h);
    if (o->len + 1 > o->cap) o->bytes = heap_grow(o->bytes, &o->cap, o->len + 1, 1);
    o->bytes[o->len++] = (unsigned char)c;
    return 0;
}

// The source may be the destination; its bytes are read after any growth.
static I str_push_handle(I h, I src) {
    I n = heap_obj(src)->len;
    Owned *o = heap_obj(h);
    if (n > 0) {
        if (o->len + n > o->cap) o->bytes = heap_grow(o->bytes, &o->cap, o->len + n, 1);
        memcpy(o->bytes + o->len, heap_obj(src)->bytes, (size_t)n);
    }
    o->len += n;
    return 0;
}

// Append a value formatted the way say prints it.
static I str_push_value(I h, I type, I x) {
    if (type == 2) return str_push_text(h, text_at(x));
    if (type == 3) return str_push_handle(h, x);
    if (type == 1) return str_push_text(h, x ? "true" : "false");
    char digits[32];
    if (type < 0) snprintf(digits, sizeof digits, "%llu", (unsigned long long)x);
    else snprintf(digits, sizeof digits, "%lld", (long long)x);
    return str_push_text(h, digits);
}

static I str_show(I h) {
    Owned *o = heap_obj(h);
    if (o->len > 0 && fwrite(o->bytes, 1, (size_t)o->len, stdout) != (size_t)o->len) exit(102);
    return 0;
}

static I str_equal(I a, I b) {
    Owned *x = heap_obj(a), *y = heap_obj(b);
    return x->len == y->len && (x->len == 0 || memcmp(x->bytes, y->bytes, (size_t)x->len) == 0);
}

static I vec_new(void) { return heap_new(); }

static I vec_clone(I src) {
    I h = heap_new();
    Owned *s = heap_obj(src), *d = heap_obj(h);
    I n = s->len;
    if (n > 0) { d->items = heap_grow(NULL, &d->cap, n, sizeof(I)); memcpy(d->items, s->items, (size_t)n * sizeof(I)); }
    d->len = n;
    return h;
}

static I vec_from(const I *items, I n) {
    I h = heap_new();
    Owned *o = heap_obj(h);
    if (n > 0) { o->items = heap_grow(NULL, &o->cap, n, sizeof(I)); memcpy(o->items, items, (size_t)n * sizeof(I)); }
    o->len = n;
    return h;
}

static I vec_len(I h) { return heap_obj(h)->len; }

static I vec_get(I h, I i) {
    Owned *o = heap_obj(h);
    return o->items[bounds(i,o->len)];
}

static I vec_set(I h, I i, I v) {
    Owned *o = heap_obj(h);
    o->items[bounds(i,o->len)] = v;
    return 0;
}

static I vec_push(I h, I v) {
    Owned *o = heap_obj(h);
    if (o->len == o->cap) o->items = heap_grow(o->items, &o->cap, o->len + 1, sizeof(I));
    o->items[o->len++] = v;
    return 0;
}

static I vec_pop(I h) {
    Owned *o = heap_obj(h);
    if (o->len == 0) { fputs("train: panic: pop from empty vector\n",stderr); exit(101); }
    return o->items[--o->len];
}

static void show(I type,I x) {
    if(type==2) bt_text(text_at(x));
    else if(type==1) bt_text(x ? "true" : "false");
    else if(type==3) str_show(x);
    else if(type<0) printf("%llu",(unsigned long long)x);
    else bt_num(x);
}
static void check_assert(I value,I line) {
    if(!value) {
        fprintf(stderr,"train: panic: assertion failed at line %lld\n",(long long)line);
        exit(101);
    }
}
#endif
#endif
