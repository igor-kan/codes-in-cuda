#include "interface.cuh"
#include <cmath>

namespace cu_reverse_swap_d68 {

__global__ void reverse_kernel(const float* __restrict__ in,
                               float* __restrict__ out,
                               int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = in[n - 1 - i];
}

void launch_reverse(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    reverse_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_reverse_swap_d68
