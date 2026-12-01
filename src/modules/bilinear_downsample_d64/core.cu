#include "interface.cuh"
#include <cmath>

namespace cu_bilinear_downsample_d64 {

constexpr int kResizeSrcWidth = 16;
constexpr int kResizeDstWidth = 8;

__global__ void bilinear_downsample_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int height = n / kResizeSrcWidth;
    int dst_h = height / 2;
    int total = kResizeDstWidth * dst_h;
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx >= total) return;
    int dr = idx / kResizeDstWidth;
    int dc = idx % kResizeDstWidth;
    float sy = static_cast<float>(dr) * 2.0f;
    float sx = static_cast<float>(dc) * 2.0f;
    int y0 = static_cast<int>(sy);
    int x0 = static_cast<int>(sx);
    int y1 = min(y0 + 1, height - 1);
    int x1 = min(x0 + 1, kResizeSrcWidth - 1);
    float fy = sy - static_cast<float>(y0);
    float fx = sx - static_cast<float>(x0);
    float v00 = in[y0 * kResizeSrcWidth + x0];
    float v01 = in[y0 * kResizeSrcWidth + x1];
    float v10 = in[y1 * kResizeSrcWidth + x0];
    float v11 = in[y1 * kResizeSrcWidth + x1];
    float top = v00 + (v01 - v00) * fx;
    float bot = v10 + (v11 - v10) * fx;
    out[idx] = top + (bot - top) * fy;
}

void launch_bilinear_downsample(const float* d_in, float* d_out, int n) {
    int total = kResizeDstWidth * ((n / kResizeSrcWidth) / 2);
    int blocks = (total + 255) / 256;
    if (blocks < 1) blocks = 1;
    bilinear_downsample_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_bilinear_downsample_d64
