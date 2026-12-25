// Thread-local frame storage. A buffer has value semantics: a copied
// pointer marks its buffer shared, and the next mutation works on a private
// clone. A buffer that was never shared is mutated in place, with doubling
// capacity, so pushes and element writes are amortised O(1). No user-visible
// raw pointers.
#define _CRT_RAND_S
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#ifdef _MSC_VER
#include <intrin.h>
#endif
#ifdef __linux__
#include <sys/random.h>
#endif
typedef uint64_t U;
typedef struct { U len; unsigned char data[]; } Buffer;

// Generated programs export train_flush_stdout; standalone builds of this
// runtime (tests) fall back to a no-op.
#ifdef _MSC_VER
void train_flush_stdout_none(void) {}
#pragma comment(linker, "/alternatename:train_flush_stdout=train_flush_stdout_none")
void train_flush_stdout(void);
#define TRAIN_TLS __declspec(thread)
#else
__attribute__((weak)) void train_flush_stdout(void) {}
#define TRAIN_TLS _Thread_local
#endif
static void fail(const char *msg) {
    train_flush_stdout();
    fprintf(stderr,"train: panic: %s\n",msg);
    _Exit(101);
}

// A random number that this process keeps: nobody outside can choose keys that
// `railway.hash` sends to one place. Tasks may ask for it at the same time.
static U secret(void) {
    static U kept;
    // A thread's own copy, so that only its first use has to be atomic.
    static TRAIN_TLS U here;
    if (!here) {
        U drawn=0;
#ifdef _WIN32
        unsigned part[2]={0,0};
        rand_s(&part[0]); rand_s(&part[1]);
        memcpy(&drawn,part,8);
#elif defined(__APPLE__)
        arc4random_buf(&drawn,8);
#else
        if (getrandom(&drawn,8,0)!=8) drawn=0;
#endif
        // Without a source, at least where the system put the stack.
        drawn=(drawn^(U)&drawn)|1;
#ifdef _MSC_VER
        U old=(U)_InterlockedCompareExchange64((volatile long long*)&kept,(long long)drawn,0);
#else
        U old=__sync_val_compare_and_swap(&kept,0,drawn);
#endif
        here=old ? old : drawn;
    }
    return here;
}

// Every live buffer has one record. Records form a list ordered by frame
// depth, newest first: `prev` is older, `next` is newer. A record's depth is
// the frame that frees it. Invariant: a buffer that holds a pointer to
// another buffer has a depth no smaller than that buffer's depth, so a frame
// sweep never needs to look at older frames.
typedef struct Allocation {
    Buffer *buffer;
    U width, cap, depth;
    struct Allocation *prev, *next, *pending, *bucket_next, *index_next;
    // `scan`: elements may hold buffer pointers.
    int live, shared, scan;
} Allocation;
static TRAIN_TLS Allocation *head;
static TRAIN_TLS U depth;
// A sweep at a cleanup point inside a function is paced like a tracing
// collector: it runs once the bytes allocated since the last one reach the
// threshold, so marking a long-lived frame's data is paid for by that
// allocation. Skipping it is safe: unreachable buffers stay listed and a
// later sweep frees them. A sweep on function exit always runs; it only
// looks at what the returning frame still holds, and without it a callee's
// garbage would pile up in its caller.
//
// The count and the threshold are kept per frame. A sweep looks at one
// frame only, so it must not forget what the callers of that frame have
// allocated: with one count for all frames, a callee that sweeps after each
// allocation kept a caller looping over it from ever reaching its own
// threshold. A returning frame hands its count to its caller with its
// buffers. Frames deeper than `FRAMES` share the last slot.
#define FRAMES 64
static TRAIN_TLS U frame_bytes[FRAMES], frame_limit[FRAMES];
static size_t frame_of(U at) {
    return at<FRAMES ? (size_t)at : FRAMES-1;
}
// The high bit of an op's width says the elements may hold pointers.
#define TRAIN_SCAN (UINT64_C(1)<<62)
// Address index of every live buffer, so an arbitrary word can be tested
// for being a buffer pointer without dereferencing it.
static TRAIN_TLS Allocation **index_table;
static TRAIN_TLS size_t index_mask, index_count;

static size_t bucket(U bits, size_t mask) {
    return (size_t)((bits >> 4) * UINT64_C(11400714819323198485) >> 24) & mask;
}
// Pointer-sized cells a buffer holds. Text buffers (width 1) hold none.
static U cells(const Allocation *node) {
    return node->scan ? node->buffer->len*node->width/8 : 0;
}

static Allocation *find(U bits) {
    if (!index_table || !bits) return NULL;
    for (Allocation *node=index_table[bucket(bits,index_mask)]; node; node=node->index_next)
        if ((U)node->buffer==bits) return node;
    return NULL;
}
static void index_insert(Allocation *node) {
    if (!index_table || index_count>index_mask) {
        size_t size=index_table ? 2*(index_mask+1) : 1024;
        Allocation **table=calloc(size,sizeof *table);
        if (!table) fail("allocation failed");
        if (index_table) {
            for (size_t i=0; i<=index_mask; ++i) {
                Allocation *chain=index_table[i];
                while (chain) {
                    Allocation *next=chain->index_next;
                    size_t slot=bucket((U)chain->buffer,size-1);
                    chain->index_next=table[slot];
                    table[slot]=chain;
                    chain=next;
                }
            }
            free(index_table);
        }
        index_table=table;
        index_mask=size-1;
    }
    size_t slot=bucket((U)node->buffer,index_mask);
    node->index_next=index_table[slot];
    index_table[slot]=node;
    ++index_count;
}
static void index_remove(Allocation *node) {
    Allocation **link=&index_table[bucket((U)node->buffer,index_mask)];
    while (*link!=node) link=&(*link)->index_next;
    *link=node->index_next;
    --index_count;
}

static void unlink_node(Allocation *node) {
    if (node->next) node->next->prev=node->prev; else head=node->prev;
    if (node->prev) node->prev->next=node->next;
}
static void link_top(Allocation *node) {
    node->prev=head;
    node->next=NULL;
    if (head) head->next=node;
    head=node;
}
static void link_below(Allocation *anchor, Allocation *node) {
    node->next=anchor;
    node->prev=anchor->prev;
    if (anchor->prev) anchor->prev->next=node;
    anchor->prev=node;
}

// Mark every buffer named by a cell shared. Integers that happen to equal a
// buffer address only cost that buffer one extra clone.
static void share_cells(const unsigned char *data, U count) {
    for (U i=0; i<count; ++i) {
        U bits;
        memcpy(&bits,data+8*i,8);
        Allocation *node=find(bits);
        if (node) node->shared=1;
    }
}

// A pointer stored into `anchor` must live as long as `anchor`: move every
// newer buffer it reaches into anchor's frame.
static void adopt_cells(Allocation *anchor, Allocation **pending, const unsigned char *data, U count) {
    for (U i=0; i<count; ++i) {
        U bits;
        memcpy(&bits,data+8*i,8);
        Allocation *node=find(bits);
        if (!node || node->depth<=anchor->depth) continue;
        unlink_node(node);
        link_below(anchor,node);
        node->depth=anchor->depth;
        node->pending=*pending;
        *pending=node;
    }
}
static void adopt(Allocation *anchor, const unsigned char *data, U count) {
    Allocation *pending=NULL;
    adopt_cells(anchor,&pending,data,count);
    while (pending) {
        Allocation *node=pending;
        pending=node->pending;
        adopt_cells(anchor,&pending,node->buffer->data,cells(node));
    }
}

// Only addresses found in the swept frame's records are followed.
// An integer collision may retain a buffer but can never cause a dereference
// of an arbitrary address. The worklist avoids recursive native stack use.
static void mark(Allocation **table, size_t mask, Allocation **pending,
                 const unsigned char *data, U count) {
    for (U i=0; i<count; ++i) {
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

// Free the buffers of frame `marker` that `roots` cannot reach. On exit the
// survivors become the caller's.
static void sweep(U marker, const unsigned char *roots, U count, int exit) {
    size_t n=0, frame=frame_of(marker);
    int due=frame_bytes[frame]>=(frame_limit[frame] ? frame_limit[frame] : 1<<20);
    if (exit || due)
        for (Allocation *node=head; node && node->depth>=marker; node=node->prev) ++n;
    if (due && !exit) frame_bytes[frame]=0;
    if (n) {
        Allocation *small[16]={0};
        size_t capacity=16;
        while (capacity<n) capacity*=2;
        Allocation **table=capacity==16 ? small : calloc(capacity,sizeof *table);
        if (!table) fail("allocation failed");
        for (Allocation *node=head; node && node->depth>=marker; node=node->prev) {
            size_t slot=bucket((U)node->buffer,capacity-1);
            node->bucket_next=table[slot];
            table[slot]=node;
        }
        Allocation *pending=NULL;
        mark(table,capacity-1,&pending,roots,count);
        while (pending) {
            Allocation *node=pending;
            pending=node->pending;
            mark(table,capacity-1,&pending,node->buffer->data,cells(node));
        }
        if (table!=small) free(table);
        Allocation *node=head;
        U kept=0;
        while (node && node->depth>=marker) {
            Allocation *older=node->prev;
            if (node->live) {
                node->live=0;
                kept+=8+node->cap*node->width;
            } else {
                unlink_node(node);
                index_remove(node);
                free(node->buffer);
                free(node);
            }
            node=older;
        }
        if (!exit) frame_limit[frame]=kept>(1<<19) ? 2*kept : 1<<20;
    }
    if (exit) {
        for (Allocation *node=head; node && node->depth>=marker; node=node->prev) node->depth=marker-1;
        depth=marker-1;
        size_t caller=frame_of(depth);
        if (caller!=frame) {
            frame_bytes[caller]+=frame_bytes[frame];
            frame_bytes[frame]=0;
            frame_limit[frame]=0;
        }
        // The outermost frame of a thread has returned and nothing is live:
        // give the index back, so a finished thread or program holds nothing.
        if (!depth && !index_count && index_table) {
            free(index_table);
            index_table=NULL;
            index_mask=0;
        }
    }
}

static Allocation *allocate(U n, U width, U cap, int scan) {
    if (cap<n) cap=n;
    if (width && cap > (SIZE_MAX-8)/width) fail("collection too large");
    frame_bytes[frame_of(depth)]+=8+cap*width;
    Buffer *p = calloc(1,8+cap*width);
    if (!p) fail("allocation failed");
    Allocation *node=calloc(1,sizeof *node);
    if (!node) fail("allocation failed");
    node->buffer=p;
    node->width=width;
    node->cap=cap;
    node->depth=depth;
    node->scan=scan && width>1;
    link_top(node);
    index_insert(node);
    p->len=n;
    return node;
}
// A private copy with room for `extra` more elements. The copy's pointer
// cells now exist twice, so the buffers they name become shared.
static Allocation *clone(const Buffer *p, U width, U extra, int scan) {
    if (extra > SIZE_MAX-p->len) fail("collection too large");
    Allocation *node=allocate(p->len,width,p->len+extra,scan);
    memcpy(node->buffer->data,p->data,p->len*width);
    share_cells(node->buffer->data,cells(node));
    return node;
}
// The record of a buffer that may be written in place: `p` itself when no
// copy of it exists, otherwise a fresh clone.
static Allocation *owned(Buffer *p, U width, U extra, int scan) {
    Allocation *node=find((U)p);
    if (!node || node->shared || node->width!=width) node=clone(p,width,extra,scan);
    return node;
}
static void reserve(Allocation *node, U need) {
    if (need<=node->cap) return;
    U cap=node->cap*2;
    if (cap<need) cap=need;
    if (cap<4) cap=4;
    if (node->width && cap > (SIZE_MAX-8)/node->width) fail("collection too large");
    frame_bytes[frame_of(depth)]+=(cap-node->cap)*node->width;
    Buffer *q=realloc(node->buffer,8+cap*node->width);
    if (!q) fail("allocation failed");
    if (q!=node->buffer) {
        index_remove(node);
        node->buffer=q;
        index_insert(node);
    }
    node->cap=cap;
}

// op, receiver, two arguments, element size in bytes.
U train_collection(U op, Buffer *p, U a, U b, U width) {
    int scan=(width&TRAIN_SCAN)!=0;
    width&=~TRAIN_SCAN;
    if (op==14) return ++depth;
    if (op==15 || op==16) {
        sweep((U)p,(const unsigned char*)a,b,op==16);
        return 0;
    }
    if (op==17) {
        // Pointer cells were stored into buffer `p`.
        Allocation *node=find((U)p);
        if (node) adopt(node,(const unsigned char*)a,b);
        return 0;
    }
    if (op==19) {
        share_cells((const unsigned char*)p,a);
        return 0;
    }
    // Raw storage primitives (RFC 0004). These blocks are not buffers: they
    // have no record, are never swept and are freed only by op 21.
    if (op==20) {
        void *block=calloc(1,(U)p ? (size_t)(U)p : 1);
        if (!block) fail("allocation failed");
        return (U)block;
    }
    if (op==21) {
        free((void*)p);
        return 0;
    }
    if (op==22) {
        memmove((void*)p,(const void*)a,(size_t)b);
        return 0;
    }
    if (op==23) return secret();
    Allocation *node;
    if (op==0) {
        node=allocate(b,width,b,scan);
        if (b && width) {
            memcpy(node->buffer->data,(void*)a,b*width);
            share_cells(node->buffer->data,cells(node));
        }
        return (U)node->buffer;
    }
    if (op==1) return p->len;
    if (op==2) {
        if (a>b || b>p->len) fail("slice out of bounds");
        node=allocate(b-a,width,b-a,scan);
        memcpy(node->buffer->data,p->data+a*width,(b-a)*width);
        share_cells(node->buffer->data,cells(node));
        return (U)node->buffer;
    }
    if (op==3) {
        if (!p->len) fail("pop from empty vector");
        node=owned(p,width,0,scan);
        Buffer *q=node->buffer;
        q->len--;
        memcpy((void*)a,q->data+q->len*width,width);
        return (U)q;
    }
    if (op==4) {
        if (a>=p->len) {
            char msg[64];
            snprintf(msg,sizeof msg,"index out of bounds: the length is %llu",(unsigned long long)p->len);
            fail(msg);
        }
        return (U)(p->data+a*width);
    }
    if (op==5) {
        Buffer *other=(Buffer*)a;
        return p->len==other->len && !memcmp(p->data,other->data,p->len);
    }
    if (op==6) return (U)clone(p,width,0,scan)->buffer;
    if (op==18) return (U)owned(p,width,0,scan)->buffer;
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
        // As `say` prints it: the shortest %g form that reads back as the same
        // value, as a float when `b` is set.
        if (value!=value) {src="NaN"; count=3; break;}
        for (int digits=1;digits<=17;digits++) {
            count=snprintf(text,sizeof text,"%.*g",digits,value);
            double back=strtod(text,0);
            if (b ? (float)back==(float)value : back==value) break;
        }
        src=text; break;
    }
    default: fail("invalid collection operation");
    }
    if ((src==text && count>=sizeof text) || count>SIZE_MAX-p->len) fail("collection too large");
    // `s.push_str(s)` appends the receiver to itself: reread it after a move.
    int self_append = op==8 && (Buffer*)a==p;
    node=owned(p,width,count,scan);
    U len=node->buffer->len;
    reserve(node,len+count);
    Buffer *q=node->buffer;
    if (self_append) src=q->data;
    memcpy(q->data+len*width,src,count*width);
    q->len=len+count;
    if (op==7 && node->scan) {
        share_cells(q->data+len*width,width/8);
        adopt(node,q->data+len*width,width/8);
    }
    return (U)q;
}

// Calls the C function `f` that is declared with `...`. `w` holds the `n`
// arguments (16 at most), each as one word; the first `named` have parameters
// and are no floats. Bit i of `floats` says that w[i] is a double.
// Words after the last argument are zeros that `f` never reads.
U train_variadic(void *f, U named, U n, const U *w, U floats) {
    typedef U (*Call)(U, ...);
    U s[16]={0};
#ifdef _WIN32
    // Each argument has one place, whatever its type. The compiler puts a
    // double in the float and in the integer register of its place.
    double d[4]={0};
    (void)named; (void)floats;
    for (U i=1;i<n && i<4;i++) memcpy(&d[i],&w[i],8);
    for (U i=4;i<n;i++) s[i]=w[i];
    return ((Call)f)(w[0],d[1],d[2],d[3],s[4],s[5],s[6],s[7],s[8],s[9],s[10],s[11],s[12],s[13],s[14],s[15]);
#elif defined(__APPLE__) && defined(__aarch64__)
    // What has no parameter is on the stack.
    typedef U (*Named)(U,U,U,U,U,U,U,U,...);
    U a[8]={0};
    (void)floats;
    for (U i=0;i<n;i++) *(i<named ? &a[i] : &s[i-named])=w[i];
    return ((Named)f)(a[0],a[1],a[2],a[3],a[4],a[5],a[6],a[7],
        s[0],s[1],s[2],s[3],s[4],s[5],s[6],s[7],s[8],s[9],s[10],s[11],s[12],s[13],s[14],s[15]);
#else
    // Integers and doubles have registers of their own; what does not fit
    // is on the stack in its order.
#ifdef __aarch64__
    enum { INTS=8 };
#else
    enum { INTS=6 };
#endif
    U a[8]={0}, na=0, nd=0, ns=0;
    double d[8]={0};
    (void)named;
    for (U i=0;i<n;i++) {
        if (floats>>i&1 && nd<8) memcpy(&d[nd++],&w[i],8);
        else if (!(floats>>i&1) && na<INTS) a[na++]=w[i];
        else s[ns++]=w[i];
    }
#ifdef __aarch64__
    return ((Call)f)(a[0],a[1],a[2],a[3],a[4],a[5],a[6],a[7],
        d[0],d[1],d[2],d[3],d[4],d[5],d[6],d[7],
        s[0],s[1],s[2],s[3],s[4],s[5],s[6],s[7],s[8],s[9],s[10],s[11],s[12],s[13],s[14],s[15]);
#else
    return ((Call)f)(a[0],a[1],a[2],a[3],a[4],a[5],
        d[0],d[1],d[2],d[3],d[4],d[5],d[6],d[7],
        s[0],s[1],s[2],s[3],s[4],s[5],s[6],s[7],s[8],s[9],s[10],s[11],s[12],s[13],s[14],s[15]);
#endif
#endif
}
