import pathlib
import sys
p=pathlib.Path(__file__).parent
N=int(sys.argv[1]) if len(sys.argv)>1 else 2_000_000
assert 1 <= N <= 10_000_000
# Four independent synthetic telemetry streams, 16-bit raw samples.
seeds=[17,31,53,89]
t=f"""// Generated deterministic telemetry processing. No user data.
fn analyse(seed: u64, samples: u64) -> u64 {{
    let mut i: u64 = 0;
    let mut state: u64 = seed;
    let mut filtered: u64 = 0;
    let mut sum: u64 = 0;
    let mut alarms: u64 = 0;
    while i < samples {{
        state = (state * 109 + 1021) % 65536;
        let calibrated = (state * 113 + 37) / 128;
        filtered = (filtered * 7 + calibrated) / 8;
        let deviation = if calibrated > filtered {{ calibrated - filtered }} else {{ filtered - calibrated }};
        if deviation > 14000 {{
            alarms = alarms + 1;
        }}
        sum = sum + deviation + filtered;
        i = i + 1;
    }}
    sum + alarms * 1000003 + filtered
}}
async fn analyse_one(seed: u64, samples: u64) -> u64 {{
    analyse(seed, samples)
}}
async fn analyse_all(samples: u64) -> u64 {{
    {' + '.join(f'analyse({s}, samples)' for s in seeds)}
}}
"""
for threads in [1,4]:
    body = f'    let h = spawn analyse_all({N});\n    let total = await h;\n' if threads==1 else ''.join(f'    let h{i} = spawn analyse_one({s}, {N});\n' for i,s in enumerate(seeds))+''.join(f'    let c{i} = await h{i};\n' for i in range(4))+'    let total = c0 + c1 + c2 + c3;\n'
    (p/f'workers{threads}.train').write_text(t+'depart {\n'+body+'    say("{total}");\n}\n')

cpp=f"""#include <cstdint>
#include <iostream>
#include <thread>
#include <array>
using u64=uint64_t;
constexpr u64 samples={N};
constexpr std::array<u64, 4> seeds{{17,31,53,89}};
static u64 analyse(u64 seed) {{
    u64 state=seed,filtered=0,sum=0,alarms=0;
    for(u64 i=0;i<samples;++i) {{
        state=(state*109+1021)%65536;
        auto calibrated=(state*113+37)/128;
        filtered=(filtered*7+calibrated)/8;
        auto deviation=calibrated>filtered ? calibrated-filtered : filtered-calibrated;
        if(deviation>14000) ++alarms;
        sum+=deviation+filtered;
    }}
    return sum+alarms*1000003+filtered;
}}
int main() {{
    std::array<u64,4> out{{}};
#if WORKERS==1
    std::thread t([&]{{for(int i=0;i<4;++i) out.at(i)=analyse(seeds.at(i));}}); t.join();
#else
    std::array<std::thread,4> t;
    for(int i=0;i<4;++i) t.at(i)=std::thread([&,i]{{out.at(i)=analyse(seeds.at(i));}});
    for(auto &v:t) v.join();
#endif
    u64 total=0; for(auto v:out) total+=v; std::cout<<total<<"\\n";
}}
"""
(p/'workers.cpp').write_text(cpp)
rs=f"""use std::thread;
const SAMPLES:u64={N};
const SEEDS:[u64;4]=[17,31,53,89];
fn analyse(seed:u64)->u64 {{
    let (mut state,mut filtered,mut sum,mut alarms)=(seed,0,0,0);
    for _ in 0..SAMPLES {{
        state=(state*109+1021)%65536;
        let calibrated=(state*113+37)/128;
        filtered=(filtered*7+calibrated)/8;
        let deviation=if calibrated>filtered {{calibrated-filtered}} else {{filtered-calibrated}};
        if deviation>14000 {{alarms+=1;}}
        sum+=deviation+filtered;
    }}
    sum+alarms*1000003+filtered
}}
fn main() {{
    #[cfg(workers_one)]
    let total=thread::spawn(|| SEEDS.into_iter().map(analyse).sum::<u64>()).join().unwrap();
    #[cfg(not(workers_one))]
    let total=SEEDS.into_iter().map(|seed|thread::spawn(move || analyse(seed))).collect::<Vec<_>>().into_iter().map(|h|h.join().unwrap()).sum::<u64>();
    println!("{{total}}");
}}
"""
(p/'workers.rs').write_text(rs)
