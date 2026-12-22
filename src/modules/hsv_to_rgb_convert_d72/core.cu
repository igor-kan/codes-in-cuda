#include "interface.cuh"
#include <cmath>

namespace cu_hsv_to_rgb_convert_d72 {

__device__ __forceinline__ void convert_hsv(float h, float s,
                                            float v, float* rgb) {
    float hh = h - floorf(h);
    float sector = hh * 6.0f;
    int sextant = static_cast<int>(floorf(sector)) % 6;
    float f = sector - floorf(sector);
    float sc = fminf(fmaxf(s, 0.0f), 1.0f);
    float vc = fminf(fmaxf(v, 0.0f), 1.0f);
    float p = vc * (1.0f - sc);
    float q = vc * (1.0f - f * sc);
    float t = vc * (1.0f - (1.0f - f) * sc);
    switch (sextant) {
        case 0: rgb[0] = vc; rgb[1] = t; rgb[2] = p; break;
        case 1: rgb[0] = q; rgb[1] = vc; rgb[2] = p; break;
        case 2: rgb[0] = p; rgb[1] = vc; rgb[2] = t; break;
        case 3: rgb[0] = p; rgb[1] = q; rgb[2] = vc; break;
        case 4: rgb[0] = t; rgb[1] = p; rgb[2] = vc; break;
        default: rgb[0] = vc; rgb[1] = p; rgb[2] = q; break;
    }
}

__global__ void hsv_to_rgb_kernel(const float* __restrict__ hsv,
                                  float* __restrict__ rgb,
                                  int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    int base = 3 * i;
    convert_hsv(hsv[base], hsv[base + 1], hsv[base + 2], rgb + base);
}

void launch_hsv_to_rgb(const float* d_hsv, float* d_rgb, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    hsv_to_rgb_kernel<<<blocks, 256>>>(d_hsv, d_rgb, n);
}

} // namespace cu_hsv_to_rgb_convert_d72
