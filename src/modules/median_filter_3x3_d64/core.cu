#include "interface.cuh"
#include <cmath>

namespace cu_median_filter_3x3_d64 {

constexpr int kMedianWidth = 16;

__device__ __forceinline__ float median9(float* v) {
    for (int i = 1; i < 9; ++i) {
        float key = v[i];
        int j = i - 1;
        while (j >= 0 && v[j] > key) {
            v[j + 1] = v[j];
            --j;
        }
        v[j + 1] = key;
    }
    return v[4];
}

__global__ void median3x3_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx >= n) return;
    int height = n / kMedianWidth;
    int r = idx / kMedianWidth;
    int c = idx % kMedianWidth;
    if (r < 1 || r >= height - 1 || c < 1 || c >= kMedianWidth - 1) {
        out[idx] = in[idx];
        return;
    }
    float window[9];
    int t = 0;
    for (int dr = -1; dr <= 1; ++dr) {
        for (int dc = -1; dc <= 1; ++dc) {
            window[t] = in[idx + dr * kMedianWidth + dc];
            ++t;
        }
    }
    out[idx] = median9(window);
}

void launch_median3x3(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    median3x3_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_median_filter_3x3_d64
