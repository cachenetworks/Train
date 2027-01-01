#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
extern int64_t tr_record_box_alloc(int64_t n);
extern void tr_record_box_release(int64_t w);
static int64_t make(uint64_t tag) {
    int64_t h = tr_record_box_alloc(32);
    if (!h) exit(20);
    uint64_t *p = (uint64_t *)(uintptr_t)h;
    for (int j=0; j<4; ++j) p[j] = tag ^ (uint64_t)j;
    return h;
}
static void check(int64_t h, uint64_t tag) {
    uint64_t *p = (uint64_t *)(uintptr_t)h;
    for (int j=0; j<4; ++j) if (p[j] != (tag ^ (uint64_t)j)) exit(21);
}
int main(int argc, char **argv) {
    enum { groups=4096, width=80 };
    int64_t *keep = calloc(groups, sizeof(*keep));
    if (!keep) return 22;
    if (argc>1 && strcmp(argv[1],"dense")==0) {
        for (int i=0;i<groups;++i) keep[i]=make((uint64_t)i);
        for (int i=groups-1;i>=0;--i) {check(keep[i],(uint64_t)i); tr_record_box_release(keep[i]);}
    } else {
        for (int i=0;i<groups;++i) {
            int64_t tmp[width];
            for (int j=0;j<width;++j) tmp[j]=make(((uint64_t)i<<16)|(uint64_t)j);
            for (int j=0;j<width-1;++j) {check(tmp[j],((uint64_t)i<<16)|(uint64_t)j);tr_record_box_release(tmp[j]);}
            keep[i]=tmp[width-1];
        }
        for (int i=0;i<groups;++i) {
            check(keep[i],((uint64_t)i<<16)|(width-1));tr_record_box_release(keep[i]);
        }
    }
    free(keep);
    puts("record cells verified");
    return 0;
}
