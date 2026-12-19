// Standalone white-box test of the runtime storage contract.
#include <assert.h>
#include "../crates/locomotive/collections.c"

int main(void) {
    assert(!head);
    Buffer *caller = allocate(1,1);
    Allocation *base = head;
    Buffer *leaf = allocate(3,1);
    memcpy(leaf->data,"abc",3);
    Buffer *nested = allocate(2,8);
    memcpy(nested->data,&leaf,8);
    memcpy(nested->data+8,&caller,8);
    allocate(20,8);
    U roots[] = {(U)nested, 42};
    leave_frame(base,(unsigned char*)roots,2);
    assert(head->buffer==nested && head->prev->buffer==leaf);
    assert(head->prev->prev==base && base->buffer==caller);
    assert(!memcmp(leaf->data,"abc",3));
    for (int i=0; i<10000; ++i) {
        allocate(32,8);
        leave_frame(base,(unsigned char*)roots,2);
        assert(head->prev->prev==base);
    }
    leave_frame(base,NULL,0);
    assert(head==base);
    leave_frame(NULL,NULL,0);
    assert(!head);
    return 0;
}
