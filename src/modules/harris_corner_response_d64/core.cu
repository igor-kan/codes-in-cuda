#include "interface.cuh"
#include <cmath>

namespace cu_harris_corner_response_d64 {

constexpr int kHarrisWidth = 16;
constexpr float kHarrisKappa = 0.04f;

__global__ void harris_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx >= n) return;
    int height = n / kHarrisWidth;
    int r = idx / kHarrisWidth;
    int c = idx % kHarrisWidth;
    if (r < 1 || r >= height - 1 || c < 1 || c >= kHarrisWidth - 1) {
        out[idx] = 0.0f;
        return;
    }
    float sxx = 0.0f;
    float syy = 0.0f;
    float sxy = 0.0f;
    for (int dr = -1; dr <= 1; ++dr) {
        for (int dc = -1; dc <= 1; ++dc) {
            int p = idx + dr * kHarrisWidth + dc;
            float ix = 0.5f * (in[p + 1] - in[p - 1]);
            float iy = 0.5f * (in[p + kHarrisWidth] - in[p - kHarrisWidth]);
            sxx += ix * ix;
            syy += iy * iy;
            sxy += ix * iy;
        }
    }
    float det = sxx * syy - sxy * sxy;
    float tr = sxx + syy;
    out[idx] = det - kHarrisKappa * tr * tr;
}

void launch_harris_response(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    harris_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_harris_corner_response_d64
