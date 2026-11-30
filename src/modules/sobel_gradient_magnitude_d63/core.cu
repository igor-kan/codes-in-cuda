#include "interface.cuh"
#include <cmath>

namespace cu_sobel_gradient_magnitude_d63 {

constexpr int kSobelWidth = 16;

__global__ void sobel_gradient_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx >= n) return;
    int height = n / kSobelWidth;
    int r = idx / kSobelWidth;
    int c = idx % kSobelWidth;
    if (r <= 0 || r >= height - 1 || c <= 0 || c >= kSobelWidth - 1) {
        out[idx] = 0.0f;
        return;
    }
    int upper = idx - kSobelWidth;
    int lower = idx + kSobelWidth;
    float gx = -in[upper - 1] + in[upper + 1]
               - 2.0f * in[idx - 1] + 2.0f * in[idx + 1]
               - in[lower - 1] + in[lower + 1];
    float gy = -in[upper - 1] - 2.0f * in[upper] - in[upper + 1]
               + in[lower - 1] + 2.0f * in[lower] + in[lower + 1];
    out[idx] = gx * gx + gy * gy;
}

void launch_sobel_gradient(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    sobel_gradient_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_sobel_gradient_magnitude_d63
