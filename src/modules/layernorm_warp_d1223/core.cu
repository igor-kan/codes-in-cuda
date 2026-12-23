#include "interface.cuh"
#include <cmath>

namespace cu_layernorm_warp_d1223 {

__global__ void layernorm_warp_kernel_d1223(const float* x, float* out, int n, float eps) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    if (tid >= n) return;
    float v = x[tid];
    float sum = v;
    for (int off = 16; off > 0; off >>= 1) sum += __shfl_xor_sync(0xffffffffu, sum, off);
    float mean = sum / 32.0f;
    float diff = v - mean;
    float vsum = diff * diff;
    for (int off = 16; off > 0; off >>= 1) vsum += __shfl_xor_sync(0xffffffffu, vsum, off);
    float inv_std = rsqrtf(vsum / 32.0f + eps);
    out[tid] = diff * inv_std;
}

} // namespace cu_layernorm_warp_d1223
