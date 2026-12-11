#include "interface.cuh"
#include <cmath>

namespace cu_swish_activation_d69 {

__device__ __forceinline__ float swish(float x) {
    float gate = 1.0f / (1.0f + expf(-x));
    return x * gate;
}

__global__ void swish_kernel(const float* __restrict__ in,
                             float* __restrict__ out,
                             int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = swish(in[i]);
}

void launch_swish(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    swish_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_swish_activation_d69
