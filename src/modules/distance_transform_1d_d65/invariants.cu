#include "interface.cuh"
#include <cassert>
#include <cmath>

namespace cu_distance_transform_1d_d65 {

void verify_finite_output(const float* host_buf, int n) {
    for (int i = 0; i < n; ++i) {
        assert(std::isfinite(host_buf[i]));
    }
}

} // namespace cu_distance_transform_1d_d65
