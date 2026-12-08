#include "interface.cuh"
#include <cmath>

namespace cu_soft_sign_activation_d67 {

__global__ void softsign_kernel(const float* __restrict__ in,
                                float* __restrict__ out,
                                int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    float x = in[i];
    out[i] = x / (1.0f + fabsf(x));
}

void launch_softsign(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    softsign_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_soft_sign_activation_d67
