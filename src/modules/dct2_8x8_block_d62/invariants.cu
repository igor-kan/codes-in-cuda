#include "interface.cuh"
#include <cassert>
#include <cmath>

namespace cu_dct2_8x8_block_d62 {

void verify_finite_output(const float* host_buf, int n) {
    for (int i = 0; i < n; ++i) {
        assert(std::isfinite(host_buf[i]));
    }
}

} // namespace cu_dct2_8x8_block_d62
