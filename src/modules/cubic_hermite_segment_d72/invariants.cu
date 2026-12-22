#include "interface.cuh"
#include <cassert>
#include <cmath>

namespace cu_cubic_hermite_segment_d72 {

void verify_finite_output(const float* host_buf, int n) {
    for (int i = 0; i < n; ++i) {
        assert(std::isfinite(host_buf[i]));
    }
}

} // namespace cu_cubic_hermite_segment_d72
