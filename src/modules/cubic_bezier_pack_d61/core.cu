#include "interface.cuh"
#include <cmath>

namespace cu_cubic_bezier_pack_d61 {

__global__ void cubic_bezier_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int b = blockIdx.x * blockDim.x + threadIdx.x;
    int base = b * 5;
    if (base + 4 >= n) return;
    float t = fminf(fmaxf(in[base], 0.0f), 1.0f);
    float mt = 1.0f - t;
    float w0 = mt * mt * mt;
    float w1 = 3.0f * mt * mt * t;
    float w2 = 3.0f * mt * t * t;
    float w3 = t * t * t;
    out[b] = w0 * in[base + 1] + w1 * in[base + 2] + w2 * in[base + 3] + w3 * in[base + 4];
}
void launch_cubic_bezier(const float* d_in, float* d_out, int n) {
    int curves = n / 5;
    int blocks = (curves + 255) / 256;
    if (blocks < 1) blocks = 1;
    cubic_bezier_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_cubic_bezier_pack_d61
