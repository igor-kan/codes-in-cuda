#include "interface.cuh"
#include <cassert>
#include <cmath>

namespace cu_gray_code_decode_d62 {

void verify_finite_output(const float* host_buf, int n) {
    for (int i = 0; i < n; ++i) {
        assert(std::isfinite(host_buf[i]));
    }
}

} // namespace cu_gray_code_decode_d62
