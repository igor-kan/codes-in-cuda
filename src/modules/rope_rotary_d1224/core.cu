#include "interface.cuh"
#include <cmath>

namespace cu_rope_rotary_d1224 {

__global__ void rope_apply_kernel_d1224(const float* in, float* out, int n, float pos) {
    int pair_idx = blockIdx.x * blockDim.x + threadIdx.x;
    int i = pair_idx * 2;
    if (i + 1 >= n) return;
    float inv_freq = powf(10000.0f, -static_cast<float>(pair_idx) / 128.0f);
    float angle = pos * inv_freq;
    float cs = cosf(angle), sn = sinf(angle);
    float x0 = in[i], x1 = in[i + 1];
    out[i]     = x0 * cs - x1 * sn;
    out[i + 1] = x0 * sn + x1 * cs;
}

} // namespace cu_rope_rotary_d1224
