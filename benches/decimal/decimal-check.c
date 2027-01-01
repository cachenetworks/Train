#include <stdint.h>
#include <inttypes.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
extern void tr_decimal_write(int64_t,int64_t,int64_t);
static int check(uint64_t raw) {
    int64_t value;
    memcpy(&value,&raw,sizeof value);
    if(value>0) value=-value;
    char expected[32], actual[64];
    snprintf(expected,sizeof expected,"%" PRId64,value);
    const char *digits=expected+(expected[0]=='-');
    size_t width=strlen(digits);
    memset(actual,0x55,sizeof actual);
    tr_decimal_write((int64_t)(intptr_t)(actual+8),(int64_t)width,value);
    if(memcmp(actual+8,digits,width)) return 1;
    for(size_t i=0;i<8;i++) if(actual[i]!=0x55) return 2;
    for(size_t i=8+width;i<sizeof actual;i++) if(actual[i]!=0x55) return 3;
    return 0;
}
int main(void) {
    uint64_t state=0xcf02c3a7297a3d65ULL;
    for(uint64_t x=1;x<=1000000000000000000ULL;x*=10) {
        for(int d=-2;d<=2;d++) if(check(x+d)||check(0-(x+d))) return 1;
    }
    if(check(0)||check(INT64_MIN)||check(INT64_MAX)) return 2;
    for(int i=0;i<100000;i++) {
        state^=state>>12;state^=state<<25;state^=state>>27;
        if(check(state*UINT64_C(2685821657736338717))) return 3;
    }
    puts("100000 random magnitudes, decimal boundaries and exact canaries passed");
}
