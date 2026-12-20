// Thread-local frame storage. Values are immutable snapshots except
// while writing to a newly cloned buffer. No user-visible raw pointers.
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef uint64_t U;
typedef struct { U len; unsigned char data[]; } Buffer;

// Generated programs export train_flush_stdout; standalone builds of this
// runtime (tests) fall back to a no-op.
#ifdef _MSC_VER
void train_flush_stdout_none(void) {}
#pragma comment(linker, "/alternatename:train_flush_stdout=train_flush_stdout_none")
void train_flush_stdout(void);
#else
__attribute__((weak)) void train_flush_stdout(void) {}
#endif
static void fail(const char *msg) {
    train_flush_stdout();
    fprintf(stderr,"train: panic: %s\n",msg);
    _Exit(101);
}
typedef struct Allocation {
    Buffer *buffer;
    U cells;
    struct Allocation *prev, *pending, *bucket_next;
    int live;
} Allocation;
#ifdef _MSC_VER
static __declspec(thread) Allocation *head;
#else
static _Thread_local Allocation *head;
#endif

// Only addresses found in the current frame's allocation list are followed.
// An integer collision may retain a buffer but can never cause a dereference
// of an arbitrary address. The worklist avoids recursive native stack use.
// Frame-local address index. Only trusted allocation records enter the
// chains. Candidate words (including arbitrary integers) are never pointers.
static size_t bucket(U bits, size_t mask) {
    return (size_t)((bits >> 4) * UINT64_C(11400714819323198485) >> 24) & mask;
}

static void mark(Allocation **table, size_t mask, Allocation **pending,
                 const unsigned char *data, U cells) {
    for (U i=0; i<cells; ++i) {
        U bits;
        memcpy(&bits,data+8*i,8);
        for (Allocation *node=table[bucket(bits,mask)]; node; node=node->bucket_next) {
            if ((U)node->buffer!=bits) continue;
            if (!node->live) {
                node->live=1;
                node->pending=*pending;
                *pending=node;
            }
            break;
        }
    }
}

static void leave_frame(Allocation *base, const unsigned char *roots, U count) {
    if (head==base) return;
    size_t n=0;
    for (Allocation *node=head; node!=base; node=node->prev) ++n;
    Allocation *small[16]={0};
    size_t capacity=16;
    while (capacity<n) capacity*=2;
    Allocation **table=capacity==16 ? small : calloc(capacity,sizeof *table);
    if (!table) fail("allocation failed");
    for (Allocation *node=head; node!=base; node=node->prev) {
        size_t slot=bucket((U)node->buffer,capacity-1);
        node->bucket_next=table[slot];
        table[slot]=node;
    }
    Allocation *pending=NULL;
    mark(table,capacity-1,&pending,roots,count);
    while (pending) {
        Allocation *node=pending;
        pending=node->pending;
        mark(table,capacity-1,&pending,node->buffer->data,node->cells);
    }
    if (table!=small) free(table);
    Allocation **link=&head;
    while (*link!=base) {
        Allocation *node=*link;
        if (node->live) {
            node->live=0;
            link=&node->prev;
        } else {
            *link=node->prev;
            free(node->buffer);
            free(node);
        }
    }
}

static Buffer *allocate(U n, U width) {
    if (width && n > (SIZE_MAX-8)/width) fail("collection too large");
    Buffer *p = calloc(1,8+n*width);
    if (!p) fail("allocation failed");
    Allocation *node=calloc(1,sizeof *node);
    if (!node) fail("allocation failed");
    node->buffer=p;
    node->cells=width>1 ? n*width/8 : 0;
    node->prev=head;
    head=node;
    p->len=n;
    return p;
}
// op, receiver, two arguments, element size in bytes.
U train_collection(U op, Buffer *p, U a, U b, U width) {
    if (op==14) return (U)head;
    if (op==15) {
        leave_frame((Allocation*)p,(const unsigned char*)a,b);
        return 0;
    }
    Buffer *q;
    if (op==0) {
        q=allocate(b,width);
        if (b && width) memcpy(q->data,(void*)a,b*width);
        return (U)q;
    }
    if (op==1) return p->len;
    if (op==2) {
        if (a>b || b>p->len) fail("slice out of bounds");
        if (width==1 && ((a<p->len && (p->data[a]&192)==128) ||
                         (b<p->len && (p->data[b]&192)==128))) fail("invalid UTF-8 boundary");
        q=allocate(b-a,width);
        memcpy(q->data,p->data+a*width,(b-a)*width);
        return (U)q;
    }
    if (op==3) {
        if (!p->len) fail("pop from empty vector");
        q=allocate(p->len-1,width);
        memcpy(q->data,p->data,q->len*width);
        memcpy((void*)a,p->data+q->len*width,width);
        return (U)q;
    }
    if (op==4) {
        if (a>=p->len) fail("index out of bounds");
        return (U)(p->data+a*width);
    }
    if (op==5) {
        Buffer *other=(Buffer*)a;
        return p->len==other->len && !memcmp(p->data,other->data,p->len);
    }
    if (op==6) return train_collection(2,p,0,p->len,width);
    char text[512];
    const void *src=(void*)a;
    U count=1;
    switch(op) {
    case 7: break; // vector push
    case 8: src=((Buffer*)a)->data; count=((Buffer*)a)->len; break;
    case 9:
        if (a>0x10ffff || (a>=0xd800 && a<=0xdfff)) fail("invalid character");
        count=a<128?1:a<2048?2:a<65536?3:4;
        for (U i=count-1;i;i--) {text[i]=(char)(128|(a&63)); a>>=6;}
        text[0]=(char)(a|(count==1?0:count==2?192:count==3?224:240));
        src=text; break;
    case 10: src=a?"true":"false"; count=a?4:5; break;
    case 11: count=snprintf(text,sizeof text,"%lld",(long long)a); src=text; break;
    case 12: count=snprintf(text,sizeof text,"%llu",(unsigned long long)a); src=text; break;
    case 13: {
        double value;
        memcpy(&value,&a,8);
        count=snprintf(text,sizeof text,"%g",value); src=text; break;
    }
    default: fail("invalid collection operation");
    }
    if ((src==text && count>=sizeof text) || count>SIZE_MAX-p->len) fail("collection too large");
    q=allocate(p->len+count,width);
    memcpy(q->data,p->data,p->len*width);
    memcpy(q->data+p->len*width,src,count*width);
    return (U)q;
}
