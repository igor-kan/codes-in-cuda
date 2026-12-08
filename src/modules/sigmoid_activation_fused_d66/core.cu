#include "interface.cuh"
#include <cmath>

namespace cu_sigmoid_activation_fused_d66 {

__global__ void sigmoid_kernel(const float* __restrict__ in,
                               float* __restrict__ out,
                               int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = 1.0f / (1.0f + expf(-in[i]));
}

void launch_sigmoid(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    sigmoid_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_sigmoid_activation_fused_d66
