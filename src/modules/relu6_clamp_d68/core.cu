#include "interface.cuh"
#include <cmath>

namespace cu_relu6_clamp_d68 {

constexpr float kRelu6Ceiling = 6.0f;

__device__ __forceinline__ float relu6(float x) {
    return fminf(fmaxf(x, 0.0f), kRelu6Ceiling);
}

__global__ void relu6_kernel(const float* __restrict__ in,
                             float* __restrict__ out,
                             int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = relu6(in[i]);
}

void launch_relu6(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    relu6_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_relu6_clamp_d68
