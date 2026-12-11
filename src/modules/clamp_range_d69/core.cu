#include "interface.cuh"
#include <cmath>

namespace cu_clamp_range_d69 {

constexpr float kClampLo = -2.0f;
constexpr float kClampHi = 2.0f;

__device__ __forceinline__ float clamp_range(float x) {
    return fminf(fmaxf(x, kClampLo), kClampHi);
}

__global__ void clamp_kernel(const float* __restrict__ in,
                             float* __restrict__ out,
                             int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = clamp_range(in[i]);
}

void launch_clamp(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    clamp_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_clamp_range_d69
