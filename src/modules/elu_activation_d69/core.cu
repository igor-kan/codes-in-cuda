#include "interface.cuh"
#include <cmath>

namespace cu_elu_activation_d69 {

constexpr float kEluAlpha = 1.0f;

__device__ __forceinline__ float elu(float x) {
    return x > 0.0f ? x : kEluAlpha * expm1f(x);
}

__global__ void elu_kernel(const float* __restrict__ in,
                           float* __restrict__ out,
                           int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = elu(in[i]);
}

void launch_elu(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    elu_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_elu_activation_d69
