#include "interface.cuh"
#include <cmath>

namespace cu_tv_denoise_step_1d_d72 {

constexpr float kTvLambda = 0.15f;
constexpr float kTvEps = 1e-8f;

__device__ __forceinline__ int clamp_tv_index(int idx, int n) {
    if (idx < 0) return 0;
    if (idx >= n) return n - 1;
    return idx;
}

__global__ void tv_step_kernel(const float* __restrict__ in,
                               float* __restrict__ out,
                               int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    int l = clamp_tv_index(i - 1, n);
    int r = clamp_tv_index(i + 1, n);
    float dl = in[i] - in[l];
    float dr = in[r] - in[i];
    float mag = sqrtf(dl * dl + dr * dr + kTvEps);
    float div = dl / mag - dr / mag;
    out[i] = in[i] + kTvLambda * div;
}

void launch_tv_denoise_step(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    tv_step_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_tv_denoise_step_1d_d72
