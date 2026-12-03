#include "interface.cuh"
#include <cmath>

namespace cu_polygon_shoelace_area_d65 {

constexpr int kVertsPerQuad = 8;
constexpr int kQuadDims = 4;

__global__ void shoelace_area_kernel(const float* __restrict__ in,
                                     float* __restrict__ out,
                                     int quads) {
    int q = blockIdx.x * blockDim.x + threadIdx.x;
    if (q >= quads) return;
    const float* p = in + q * kVertsPerQuad;
    float area2 = 0.0f;
    #pragma unroll
    for (int i = 0; i < kQuadDims; ++i) {
        int j = (i + 1) % kQuadDims;
        area2 += p[2 * i] * p[2 * j + 1] - p[2 * j] * p[2 * i + 1];
    }
    out[q] = 0.5f * fabsf(area2);
}

void launch_shoelace_area(const float* d_in, float* d_out, int n) {
    int quads = n / kVertsPerQuad;
    int blocks = (quads + 255) / 256;
    if (blocks < 1) blocks = 1;
    shoelace_area_kernel<<<blocks, 256>>>(d_in, d_out, quads);
}

} // namespace cu_polygon_shoelace_area_d65
