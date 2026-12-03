#include "interface.cuh"
#include <cmath>

namespace cu_distance_transform_1d_d65 {

constexpr int kDtWidth = 32;

__global__ void distance_transform_kernel(const float* __restrict__ in,
                                          float* __restrict__ out,
                                          int rows) {
    int r = blockIdx.x * blockDim.x + threadIdx.x;
    if (r >= rows) return;
    int base = r * kDtWidth;
    for (int c = 0; c < kDtWidth; ++c) {
        float best = 1e30f;
        for (int k = 0; k < kDtWidth; ++k) {
            if (in[base + k] == 0.0f) {
                float d = static_cast<float>((c - k) * (c - k));
                best = fminf(best, d);
            }
        }
        out[base + c] = best;
    }
}

void launch_distance_transform(const float* d_in, float* d_out, int n) {
    int rows = n / kDtWidth;
    int blocks = (rows + 255) / 256;
    if (blocks < 1) blocks = 1;
    distance_transform_kernel<<<blocks, 256>>>(d_in, d_out, rows);
}

} // namespace cu_distance_transform_1d_d65
