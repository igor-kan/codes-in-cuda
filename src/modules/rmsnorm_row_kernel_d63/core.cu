#include "interface.cuh"
#include <cmath>

namespace cu_rmsnorm_row_kernel_d63 {

constexpr int kRmsRowWidth = 64;
constexpr float kRmsEpsilon = 1.0e-6f;

__global__ void rmsnorm_row_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int row = blockIdx.x * blockDim.x + threadIdx.x;
    int rows = n / kRmsRowWidth;
    if (row >= rows) return;
    int base = row * kRmsRowWidth;
    float acc = 0.0f;
    for (int i = 0; i < kRmsRowWidth; ++i) {
        float v = in[base + i];
        acc += v * v;
    }
    float scale = rsqrtf(acc / static_cast<float>(kRmsRowWidth) + kRmsEpsilon);
    for (int i = 0; i < kRmsRowWidth; ++i) {
        out[base + i] = in[base + i] * scale;
    }
}

void launch_rmsnorm_row(const float* d_in, float* d_out, int n) {
    int rows = n / kRmsRowWidth;
    int blocks = (rows + 255) / 256;
    if (blocks < 1) blocks = 1;
    rmsnorm_row_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_rmsnorm_row_kernel_d63
