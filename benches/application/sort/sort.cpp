#include <cstdint>
#include <vector>
#include <iostream>
#include <algorithm>
#include <utility>
using U = std::uint64_t;
struct Record { U stamp, customer, amount, sequence; };
bool before(Record a, Record b) {
    if (a.stamp != b.stamp) return a.stamp < b.stamp;
    return a.customer < b.customer;
}
std::vector<Record> sorted(std::vector<Record> from) {
    const U n = from.size();
    for (U run = 1; run < n; run *= 2) {
        std::vector<Record> to;
        U start = 0;
        while (start < n) {
            const U mid = std::min(start + run, n);
            const U end = std::min(mid + run, n);
            U a = start, b = mid;
            while (a < mid || b < end) {
                if (b == end || (a < mid && !before(from.at(b), from.at(a)))) {
                    to.push_back(from.at(a)); ++a;
                } else {
                    to.push_back(from.at(b)); ++b;
                }
            }
            start = end;
        }
        from = std::move(to);
    }
    return from;
}
int main() {
    constexpr U n = 250000;
    std::vector<Record> records;
    U state = 12345;
    for (U i = 0; i < n; ++i) {
        state = (state * 48271) % 2147483647;
        const U stamp = state % 4096;
        state = (state * 48271) % 2147483647;
        const U customer = state % 97;
        state = (state * 48271) % 2147483647;
        const U amount = state % 100000;
        records.push_back({stamp,customer,amount,i});
    }
    auto output = sorted(std::move(records));
    U checksum=0, violations=0, idx=0;
    for (;idx < output.size(); ++idx) {
        const auto r = output.at(idx);
        if (idx > 0) {
            const auto p = output.at(idx-1);
            if(before(r,p)||(r.stamp==p.stamp&&r.customer==p.customer&&r.sequence<p.sequence))
                ++violations;
        }
        checksum=(checksum*131+r.stamp*7+r.customer*11+r.amount*13+r.sequence)%1000000007;
    }
    std::cout << idx << ' ' << checksum << ' ' << violations << '\n';
}
