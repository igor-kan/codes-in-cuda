#include "interface.cuh"
#include <cmath>

namespace cu_gelu_tanh_activation_d64 {

constexpr float kGeluScale = 0.7978845608f;
constexpr float kGeluCubic = 0.044715f;

__global__ void gelu_tanh_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    float x = in[i];
    float u = kGeluScale * (x + kGeluCubic * x * x * x);
    out[i] = 0.5f * x * (1.0f + tanhf(u));
}

void launch_gelu_tanh(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    gelu_tanh_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_gelu_tanh_activation_d64
