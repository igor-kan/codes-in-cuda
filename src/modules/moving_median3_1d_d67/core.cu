#include "interface.cuh"
#include <cmath>

namespace cu_moving_median3_1d_d67 {

__device__ __forceinline__ int med3_clamp(int v, int hi) {
    return v < 0 ? 0 : (v > hi ? hi : v);
}

__device__ __forceinline__ float median_three(float a, float b, float c) {
    float lo = fminf(a, b);
    float hi = fmaxf(a, b);
    return fminf(fmaxf(lo, c), hi);
}

__global__ void median3_kernel(const float* __restrict__ in,
                               float* __restrict__ out,
                               int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    float a = in[med3_clamp(i - 1, n - 1)];
    float b = in[i];
    float c = in[med3_clamp(i + 1, n - 1)];
    out[i] = median_three(a, b, c);
}

void launch_median3(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    median3_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_moving_median3_1d_d67
