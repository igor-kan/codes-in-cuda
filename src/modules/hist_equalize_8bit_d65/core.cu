#include "interface.cuh"
#include <cmath>

namespace cu_hist_equalize_8bit_d65 {

constexpr int kHistBins = 256;

__global__ void hist_equalize_kernel(const float* __restrict__ in,
                                     float* __restrict__ out,
                                     int n) {
    __shared__ int hist[kHistBins];
    __shared__ int cdf[kHistBins];
    int t = threadIdx.x;
    if (t < kHistBins) {
        hist[t] = 0;
    }
    __syncthreads();
    for (int i = t; i < n; i += blockDim.x) {
        int b = static_cast<int>(in[i]);
        b = b < 0 ? 0 : (b >= kHistBins ? kHistBins - 1 : b);
        atomicAdd(&hist[b], 1);
    }
    __syncthreads();
    if (t == 0) {
        int acc = 0;
        for (int b = 0; b < kHistBins; ++b) {
            acc += hist[b];
            cdf[b] = acc;
        }
    }
    __syncthreads();
    int total = cdf[kHistBins - 1];
    float inv = total > 0 ? 255.0f / static_cast<float>(total) : 0.0f;
    for (int i = t; i < n; i += blockDim.x) {
        int b = static_cast<int>(in[i]);
        b = b < 0 ? 0 : (b >= kHistBins ? kHistBins - 1 : b);
        out[i] = static_cast<float>(cdf[b]) * inv;
    }
}

void launch_hist_equalize(const float* d_in, float* d_out, int n) {
    hist_equalize_kernel<<<1, kHistBins>>>(d_in, d_out, n);
}

} // namespace cu_hist_equalize_8bit_d65
