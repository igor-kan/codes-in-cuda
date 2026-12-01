#include "interface.cuh"
#include <cmath>

namespace cu_maxpool2d_tile_d64 {

constexpr int kPoolWidth = 16;

__global__ void maxpool2d_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int height = n / kPoolWidth;
    int out_w = kPoolWidth / 2;
    int out_h = height / 2;
    int total = out_w * out_h;
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx >= total) return;
    int r = idx / out_w;
    int c = idx % out_w;
    int base = (2 * r) * kPoolWidth + 2 * c;
    float m = in[base];
    m = fmaxf(m, in[base + 1]);
    m = fmaxf(m, in[base + kPoolWidth]);
    m = fmaxf(m, in[base + kPoolWidth + 1]);
    out[idx] = m;
}

void launch_maxpool2d(const float* d_in, float* d_out, int n) {
    int total = (kPoolWidth / 2) * ((n / kPoolWidth) / 2);
    int blocks = (total + 255) / 256;
    if (blocks < 1) blocks = 1;
    maxpool2d_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_maxpool2d_tile_d64
