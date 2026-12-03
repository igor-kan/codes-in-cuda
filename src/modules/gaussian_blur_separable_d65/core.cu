#include "interface.cuh"
#include <cmath>

namespace cu_gaussian_blur_separable_d65 {

constexpr int kGaussWidth = 16;

__device__ __forceinline__ int gauss_clamp(int v, int hi) {
    return v < 0 ? 0 : (v > hi ? hi : v);
}

__device__ __forceinline__ float gauss_row_tap(const float* in, int r, int c, int rows) {
    int rr = gauss_clamp(r, rows - 1);
    float acc = 0.0f;
    acc += (1.0f / 16.0f) * in[rr * kGaussWidth + gauss_clamp(c - 2, kGaussWidth - 1)];
    acc += (4.0f / 16.0f) * in[rr * kGaussWidth + gauss_clamp(c - 1, kGaussWidth - 1)];
    acc += (6.0f / 16.0f) * in[rr * kGaussWidth + gauss_clamp(c, kGaussWidth - 1)];
    acc += (4.0f / 16.0f) * in[rr * kGaussWidth + gauss_clamp(c + 1, kGaussWidth - 1)];
    acc += (1.0f / 16.0f) * in[rr * kGaussWidth + gauss_clamp(c + 2, kGaussWidth - 1)];
    return acc;
}

__global__ void gaussian_blur_kernel(const float* __restrict__ in,
                                     float* __restrict__ out,
                                     int rows) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx >= rows * kGaussWidth) return;
    int r = idx / kGaussWidth;
    int c = idx % kGaussWidth;
    float acc = 0.0f;
    acc += (1.0f / 16.0f) * gauss_row_tap(in, r - 2, c, rows);
    acc += (4.0f / 16.0f) * gauss_row_tap(in, r - 1, c, rows);
    acc += (6.0f / 16.0f) * gauss_row_tap(in, r, c, rows);
    acc += (4.0f / 16.0f) * gauss_row_tap(in, r + 1, c, rows);
    acc += (1.0f / 16.0f) * gauss_row_tap(in, r + 2, c, rows);
    out[idx] = acc;
}

void launch_gaussian_blur(const float* d_in, float* d_out, int n) {
    int rows = n / kGaussWidth;
    int blocks = (rows * kGaussWidth + 255) / 256;
    if (blocks < 1) blocks = 1;
    gaussian_blur_kernel<<<blocks, 256>>>(d_in, d_out, rows);
}

} // namespace cu_gaussian_blur_separable_d65
