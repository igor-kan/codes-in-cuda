#include "interface.cuh"
#include <cmath>

namespace cu_l2_normalize_d1224 {

__global__ void l2_norm_warp_d1224(const float* in, float* out, int n, float eps) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    if (tid >= n) return;
    float v = in[tid];
    float ss = v * v;
    for (int off = 16; off > 0; off >>= 1) ss += __shfl_xor_sync(0xffffffffu, ss, off);
    out[tid] = v * rsqrtf(ss + eps);
}

} // namespace cu_l2_normalize_d1224
