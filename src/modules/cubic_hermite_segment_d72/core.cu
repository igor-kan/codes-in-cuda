#include "interface.cuh"
#include <cmath>

namespace cu_cubic_hermite_segment_d72 {

__device__ __forceinline__ float hermite_eval(float t, float p0,
                                              float m0, float p1, float m1) {
    float t2 = t * t;
    float t3 = t2 * t;
    float h00 = 2.0f * t3 - 3.0f * t2 + 1.0f;
    float h10 = t3 - 2.0f * t2 + t;
    float h01 = -2.0f * t3 + 3.0f * t2;
    float h11 = t3 - t2;
    return h00 * p0 + h10 * m0 + h01 * p1 + h11 * m1;
}

__global__ void cubic_hermite_kernel(const float* __restrict__ seg,
                                     float* __restrict__ out,
                                     int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    int base = 5 * i;
    float p0 = seg[base];
    float m0 = seg[base + 1];
    float p1 = seg[base + 2];
    float m1 = seg[base + 3];
    float t = fminf(fmaxf(seg[base + 4], 0.0f), 1.0f);
    out[i] = hermite_eval(t, p0, m0, p1, m1);
}

void launch_cubic_hermite(const float* d_segments, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    cubic_hermite_kernel<<<blocks, 256>>>(d_segments, d_out, n);
}

} // namespace cu_cubic_hermite_segment_d72
