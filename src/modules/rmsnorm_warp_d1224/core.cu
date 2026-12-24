#include "interface.cuh"
#include <cmath>

namespace cu_rmsnorm_warp_d1224 {

__global__ void rmsnorm_warp_kernel_d1224(const float* x, float* out, int n, float eps) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    if (tid >= n) return;
    float v = x[tid];
    float sq = v * v;
    for (int off = 16; off > 0; off >>= 1) sq += __shfl_xor_sync(0xffffffffu, sq, off);
    float inv_rms = rsqrtf(sq / 32.0f + eps);
    out[tid] = v * inv_rms;
}

} // namespace cu_rmsnorm_warp_d1224
