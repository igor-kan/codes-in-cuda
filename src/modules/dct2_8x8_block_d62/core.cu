#include "interface.cuh"
#include <cmath>

namespace cu_dct2_8x8_block_d62 {

#include "interface.cuh"
#include <cmath>

namespace cu_dct2_8x8_block_d62 {

constexpr float kPi = 3.14159265358979323846f;
constexpr float kNorm = 0.35355339059327376220f;

__device__ __forceinline__ float dct_weight(int idx) {
    return idx == 0 ? kNorm : kNorm * 1.41421356237309504880f;
}

__global__ void dct2_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int block = blockIdx.x * blockDim.x + threadIdx.x;
    int count = n / 64;
    if (block >= count) return;
    int base = block * 64;
    for (int u = 0; u < 8; ++u) {
        float cu = dct_weight(u);
        for (int v = 0; v < 8; ++v) {
            float cv = dct_weight(v);
            float acc = 0.0f;
            for (int y = 0; y < 8; ++y) {
                for (int x = 0; x < 8; ++x) {
                    float cx = cosf(kPi * (2.0f * static_cast<float>(x) + 1.0f) * static_cast<float>(u) / 16.0f);
                    float cy = cosf(kPi * (2.0f * static_cast<float>(y) + 1.0f) * static_cast<float>(v) / 16.0f);
                    acc += in[base + y * 8 + x] * cx * cy;
                }
            }
            out[base + u * 8 + v] = cu * cv * acc;
        }
    }
}

void launch_dct2_8x8(const float* d_in, float* d_out, int n) {
    int count = n / 64;
    int blocks = (count + 255) / 256;
    if (blocks < 1) blocks = 1;
    dct2_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_dct2_8x8_block_d62

} // namespace cu_dct2_8x8_block_d62
