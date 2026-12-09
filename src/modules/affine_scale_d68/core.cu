#include "interface.cuh"
#include <cmath>

namespace cu_affine_scale_d68 {

constexpr float kAffineSlope = 2.5f;
constexpr float kAffineBias = -1.25f;

__device__ __forceinline__ float affine_map(float x) {
    return kAffineSlope * x + kAffineBias;
}

__global__ void affine_kernel(const float* __restrict__ in,
                              float* __restrict__ out,
                              int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = affine_map(in[i]);
}

void launch_affine(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    affine_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_affine_scale_d68
