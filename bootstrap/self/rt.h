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
static void show(I type,I x) {
    if(type==2) bt_text(text_at(x));
    else if(type==1) bt_text(x ? "true" : "false");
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
