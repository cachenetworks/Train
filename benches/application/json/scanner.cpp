#include <cstdint>
#include <string>
#include <stdexcept>
#include <cstdio>
#include "input.hpp"
using u64 = uint64_t;
static inline u64 add(u64 a,u64 b) {u64 r; if(__builtin_add_overflow(a,b,&r)) throw std::overflow_error("add"); return r;}
static inline u64 mul(u64 a,u64 b) {u64 r; if(__builtin_mul_overflow(a,b,&r)) throw std::overflow_error("mul"); return r;}
u64 scan(const std::string &s) {
    u64 n=s.size(),i=0,total=0;
    while(i<n) {
        unsigned char b=s.at(i);
        if(b==34) {
            ++i;
            while(i<n && s.at(i)!=34) {
                if(s.at(i)==92) ++i;
                total=add(total,(unsigned char)s.at(i));
                ++i;
            }
            ++i;
        } else if(b>=48 && b<=57) {
            u64 number=0;
            while(i<n && s.at(i)>=48 && s.at(i)<=57) {
                number=add(mul(number,10),s.at(i)-48);
                ++i;
            }
            total=add(total,number);
        } else ++i;
    }
    return total;
}
int main() {
    u64 total=0;
    for(u64 i=0;i<500;++i) {
        asm volatile("" ::: "memory");
        total=add(total,scan(data));
    }
    std::printf("%llu\n",(unsigned long long)total);
}
