// Standalone white-box test of the runtime storage contract.
#include <assert.h>
#include "../crates/locomotive/collections.c"

static U op(U code, void *p, U a, U b, U width) { return train_collection(code,(Buffer*)p,a,b,width); }
static U enter(void) { return op(14,0,0,0,0); }
// Sweep frame `marker` now, ignoring the allocation pacing.
static void sweep_now(U marker, U *roots, U count, int exit) {
    frame_bytes[frame_of(marker)]=UINT64_MAX;
    op(exit?16:15,(void*)marker,(U)roots,count,0);
}
static U push(U vec, U value, U width) { return op(7,(void*)vec,(U)&value,0,width); }

int main(void) {
    assert(!head);
    U outer=enter();

    // Survivors of an exiting frame pass to the caller; garbage is freed.
    Allocation *caller=allocate(1,1,1,0);
    U inner=enter();
    Allocation *leaf=allocate(3,1,3,0);
    memcpy(leaf->buffer->data,"abc",3);
    Allocation *nested=allocate(2,8,2,1);
    memcpy(nested->buffer->data,&leaf->buffer,8);
    memcpy(nested->buffer->data+8,&caller->buffer,8);
    allocate(20,8,20,1);
    U roots[]={(U)nested->buffer,42};
    sweep_now(inner,roots,2,1);
    assert(head==nested && nested->prev==leaf && leaf->prev==caller && !caller->prev);
    assert(nested->depth==outer && leaf->depth==outer && depth==outer);
    assert(!memcmp(leaf->buffer->data,"abc",3));
    for (int i=0; i<10000; ++i) {
        U frame=enter();
        allocate(32,8,32,1);
        sweep_now(frame,roots,2,1);
        assert(head==nested && depth==outer);
    }

    // An unshared vector grows in place.
    U v=op(0,0,0,0,8);
    Allocation *vn=find(v);
    for (U i=0; i<1000; ++i) v=push(v,i,8);
    assert(find(v)==vn && ((Buffer*)v)->len==1000);
    for (U i=0; i<1000; ++i) assert(*(U*)op(4,(void*)v,i,0,8)==i);

    // A shared vector is cloned once; the copy keeps its contents.
    U copy=v;
    share_cells((unsigned char*)&copy,1);
    U w=push(v,7,8);
    assert(w!=copy && ((Buffer*)copy)->len==1000 && ((Buffer*)w)->len==1001);
    Allocation *wn=find(w);
    assert(wn!=vn && !wn->shared);
    U w2=push(w,8,8);
    assert(find(w2)==wn);
    // Element writes ask for an owned buffer the same way.
    assert(op(18,(void*)w2,0,0,8)==w2);
    assert(op(18,(void*)copy,0,0,8)!=copy);

    // Pop works in place and reports an empty vector.
    U x=0;
    U p=op(3,(void*)w2,(U)&x,0,8);
    assert(p==w2 && x==8 && ((Buffer*)p)->len==1001);

    // A string made in a callee frame and pushed into a caller's vector in
    // place is adopted by the caller's frame, so the callee's exit sweep
    // keeps it although no root names it.
    U names=op(0,0,0,0,8|TRAIN_SCAN);
    U callee=enter();
    U s=op(0,0,0,0,1);
    s=op(9,(void*)s,'z',0,1);
    names=op(7,(void*)names,(U)&s,0,8|TRAIN_SCAN);
    assert(find(s)->depth==find(names)->depth);
    sweep_now(callee,NULL,0,1);
    assert(find(s) && ((Buffer*)s)->data[0]=='z');

    // A store into an element hands the stored buffer to the vector's frame.
    callee=enter();
    U t=op(0,0,0,0,1);
    t=op(9,(void*)t,'y',0,1);
    U *slot=(U*)op(4,(void*)names,0,0,8);
    *slot=t;
    op(17,(void*)names,(U)slot,1,0);
    sweep_now(callee,NULL,0,1);
    assert(find(t) && ((Buffer*)t)->data[0]=='y');

    // `s.push_str(s)` reads the receiver after it may have moved.
    U text=op(0,0,0,0,1);
    for (int i=0; i<5; ++i) text=op(8,(void*)text,text,0,1);
    text=op(9,(void*)text,'a',0,1);
    for (int i=0; i<5; ++i) text=op(8,(void*)text,text,0,1);
    assert(((Buffer*)text)->len==32);
    for (int i=0; i<32; ++i) assert(((Buffer*)text)->data[i]=='a');

    // Integers equal to no buffer are never followed or marked.
    U junk[]={1,2,UINT64_MAX,(U)&junk};
    share_cells((unsigned char*)junk,4);

    // Pacing is per frame. A callee that sweeps itself after each allocation
    // does not keep the caller that loops over it from collecting what the
    // callee returned.
    U looping=enter();
    frame_bytes[frame_of(looping)]=0;
    size_t most=0;
    for (int i=0; i<200000; ++i) {
        U callee2=enter();
        Allocation *made=allocate(64,1,64,0);
        U keep[]={(U)made->buffer};
        op(15,(void*)callee2,(U)keep,1,0);
        op(16,(void*)callee2,(U)keep,1,0);
        assert(depth==looping && made->depth==looping);
        op(15,(void*)looping,0,0,0);
        size_t held=0;
        for (Allocation *node=head; node && node->depth>=looping; node=node->prev) ++held;
        if (held>most) most=held;
    }
    assert(most<40000);
    sweep_now(looping,NULL,0,1);

    // Exiting the outermost frame with no roots frees everything.
    sweep_now(outer,NULL,0,1);
    assert(!head && !index_count && depth==0);
    return 0;
}
