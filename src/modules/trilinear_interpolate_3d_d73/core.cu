#include "interface.cuh"
#include <cmath>

namespace cu_trilinear_interpolate_3d_d73 {

__device__ __forceinline__ float lerp_tri(float a, float b, float t) {
    return a + t * (b - a);
}

__device__ __forceinline__ float trilinear_eval(const float* c, float fx,
                                                float fy, float fz) {
    float x00 = lerp_tri(c[0], c[1], fx);
    float x10 = lerp_tri(c[2], c[3], fx);
    float x01 = lerp_tri(c[4], c[5], fx);
    float x11 = lerp_tri(c[6], c[7], fx);
    float y0 = lerp_tri(x00, x10, fy);
    float y1 = lerp_tri(x01, x11, fy);
    return lerp_tri(y0, y1, fz);
}

__global__ void trilinear_3d_kernel(const float* __restrict__ cubes,
                                    float* __restrict__ out,
                                    int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    int base = 11 * i;
    float fx = fminf(fmaxf(cubes[base + 8], 0.0f), 1.0f);
    float fy = fminf(fmaxf(cubes[base + 9], 0.0f), 1.0f);
    float fz = fminf(fmaxf(cubes[base + 10], 0.0f), 1.0f);
    out[i] = trilinear_eval(cubes + base, fx, fy, fz);
}

void launch_trilinear_3d(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    trilinear_3d_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_trilinear_interpolate_3d_d73
