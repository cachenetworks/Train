#include <stddef.h>
#include <zlib.h>
_Static_assert(sizeof(void*) == 8 && sizeof(uInt) == 4 && sizeof(uLong) == 8,"LP64 zlib required");
_Static_assert(sizeof(z_stream) == 112, "z_stream size");
#define CHK(m,n) _Static_assert(offsetof(z_stream,m)==n,"z_stream offset: " #m)
CHK(next_in,0); CHK(avail_in,8); CHK(total_in,16); CHK(next_out,24);
CHK(avail_out,32); CHK(total_out,40); CHK(msg,48); CHK(state,56); CHK(zalloc,64);
CHK(zfree,72); CHK(opaque,80); CHK(data_type,88); CHK(adler,96); CHK(reserved,104);
int main(void) {
    z_stream s = {0};
    if (deflateInit2(&s, 6, Z_DEFLATED, 31, 8, Z_DEFAULT_STRATEGY) != Z_OK) return 1;
    return deflateEnd(&s) != Z_OK;
}
