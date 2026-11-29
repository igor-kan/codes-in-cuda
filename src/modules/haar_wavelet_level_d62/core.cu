#include "interface.cuh"
#include <cmath>

namespace cu_haar_wavelet_level_d62 {

#include "interface.cuh"
#include <cmath>

namespace cu_haar_wavelet_level_d62 {

constexpr float kInvSqrtTwo = 0.70710678118654752440f;

__global__ void haar_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int half = n / 2;
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= half) return;
    float a = in[2 * i];
    float b = in[2 * i + 1];
    out[i] = (a + b) * kInvSqrtTwo;
    out[half + i] = (a - b) * kInvSqrtTwo;
}

void launch_haar_wavelet(const float* d_in, float* d_out, int n) {
    int half = n / 2;
    int blocks = (half + 255) / 256;
    if (blocks < 1) blocks = 1;
    haar_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_haar_wavelet_level_d62

} // namespace cu_haar_wavelet_level_d62
