#include "interface.cuh"
#include <cmath>

namespace cu_value_noise_2d_d65 {

constexpr int kNoiseWidth = 16;
constexpr float kNoiseFreq = 0.125f;

__device__ __forceinline__ float noise_hash(int x, int y) {
    unsigned h = static_cast<unsigned>(x * 374761393 + y * 668265263);
    h = (h ^ (h >> 13)) * 1274126177u;
    return static_cast<float>((h ^ (h >> 16)) & 0x00FFFFFFu) / 16777215.0f;
}

__device__ __forceinline__ float noise_fade(float t) {
    return t * t * (3.0f - 2.0f * t);
}

__global__ void value_noise_kernel(const float* __restrict__ in,
                                   float* __restrict__ out,
                                   int n) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx >= n) return;
    int r = idx / kNoiseWidth;
    int c = idx % kNoiseWidth;
    float x = static_cast<float>(c) * kNoiseFreq;
    float y = static_cast<float>(r) * kNoiseFreq;
    int x0 = static_cast<int>(floorf(x));
    int y0 = static_cast<int>(floorf(y));
    float fx = noise_fade(x - static_cast<float>(x0));
    float fy = noise_fade(y - static_cast<float>(y0));
    float v00 = noise_hash(x0, y0);
    float v10 = noise_hash(x0 + 1, y0);
    float v01 = noise_hash(x0, y0 + 1);
    float v11 = noise_hash(x0 + 1, y0 + 1);
    float top = v00 + (v10 - v00) * fx;
    float bot = v01 + (v11 - v01) * fx;
    out[idx] = top + (bot - top) * fy;
}

void launch_value_noise(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    value_noise_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_value_noise_2d_d65
