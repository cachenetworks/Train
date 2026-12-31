#include <cstdint>
#include <iostream>
#include <thread>
#include <array>
using u64=uint64_t;
constexpr u64 samples=2000000;
constexpr std::array<u64, 4> seeds{17,31,53,89};
static u64 analyse(u64 seed) {
    u64 state=seed,filtered=0,sum=0,alarms=0;
    for(u64 i=0;i<samples;++i) {
        state=(state*109+1021)%65536;
        auto calibrated=(state*113+37)/128;
        filtered=(filtered*7+calibrated)/8;
        auto deviation=calibrated>filtered ? calibrated-filtered : filtered-calibrated;
        if(deviation>14000) ++alarms;
        sum+=deviation+filtered;
    }
    return sum+alarms*1000003+filtered;
}
int main() {
    std::array<u64,4> out{};
#if WORKERS==1
    std::thread t([&]{for(int i=0;i<4;++i) out.at(i)=analyse(seeds.at(i));}); t.join();
#else
    std::array<std::thread,4> t;
    for(int i=0;i<4;++i) t.at(i)=std::thread([&,i]{out.at(i)=analyse(seeds.at(i));});
    for(auto &v:t) v.join();
#endif
    u64 total=0; for(auto v:out) total+=v; std::cout<<total<<"\n";
}
