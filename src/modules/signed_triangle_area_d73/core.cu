#include "interface.cuh"
#include <cmath>

namespace cu_signed_triangle_area_d73 {

__device__ __forceinline__ float signed_tri_area(float x0, float y0,
                                                 float x1, float y1,
                                                 float x2, float y2) {
    float cross = (x1 - x0) * (y2 - y0) - (y1 - y0) * (x2 - x0);
    return 0.5f * cross;
}

__global__ void signed_triangle_kernel(const float* __restrict__ tri,
                                       float* __restrict__ out,
                                       int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    int base = 6 * i;
    out[i] = signed_tri_area(tri[base], tri[base + 1],
                             tri[base + 2], tri[base + 3],
                             tri[base + 4], tri[base + 5]);
}

void launch_signed_triangle_area(const float* d_tri, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    signed_triangle_kernel<<<blocks, 256>>>(d_tri, d_out, n);
}

} // namespace cu_signed_triangle_area_d73
