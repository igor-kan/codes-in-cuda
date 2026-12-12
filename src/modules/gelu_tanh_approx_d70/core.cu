#include "interface.cuh"
#include <cmath>

namespace cu_gelu_tanh_approx_d70 {

constexpr float kGeluScale = 0.7978845608f;
constexpr float kGeluCubic = 0.044715f;

__device__ __forceinline__ float gelu_tanh(float x) {
    float inner = kGeluScale * (x + kGeluCubic * x * x * x);
    return 0.5f * x * (1.0f + tanhf(inner));
}

__global__ void gelu_kernel(const float* __restrict__ in,
                            float* __restrict__ out,
                            int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = gelu_tanh(in[i]);
}

void launch_gelu(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    gelu_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_gelu_tanh_approx_d70
