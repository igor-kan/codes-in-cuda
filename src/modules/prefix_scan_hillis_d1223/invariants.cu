#include "interface.cuh"
#include <cassert>
#include <cmath>

namespace cu_prefix_scan_hillis_d1223 {

void verify_finite_output(const float* host_buf, int n) {
    for (int i = 0; i < n; ++i) {
        assert(std::isfinite(host_buf[i]));
    }
}

} // namespace cu_prefix_scan_hillis_d1223
