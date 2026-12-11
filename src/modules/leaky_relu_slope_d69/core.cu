#include "interface.cuh"
#include <cmath>

namespace cu_leaky_relu_slope_d69 {

constexpr float kLeakySlope = 0.01f;

__device__ __forceinline__ float leaky_relu(float x) {
    return x >= 0.0f ? x : kLeakySlope * x;
}

__global__ void leaky_relu_kernel(const float* __restrict__ in,
                                  float* __restrict__ out,
                                  int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = leaky_relu(in[i]);
}

void launch_leaky_relu(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    leaky_relu_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_leaky_relu_slope_d69
