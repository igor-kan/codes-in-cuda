#include "interface.cuh"
#include <cassert>
#include <cmath>

namespace cu_relu6_bounded_d70 {

void verify_finite_output(const float* host_buf, int n) {
    for (int i = 0; i < n; ++i) {
        assert(std::isfinite(host_buf[i]));
    }
}

} // namespace cu_relu6_bounded_d70
