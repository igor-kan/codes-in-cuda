#include "interface.cuh"
#include <cmath>

namespace cu_hamming_xor_popc_d61 {

__global__ void hamming_xor_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (2 * i + 1 >= n) return;
    unsigned int a = __float_as_uint(in[2 * i]);
    unsigned int b = __float_as_uint(in[2 * i + 1]);
    out[i] = static_cast<float>(__popc(a ^ b));
}
void launch_hamming_xor(const float* d_in, float* d_out, int n) {
    int pairs = n / 2;
    int blocks = (pairs + 255) / 256;
    if (blocks < 1) blocks = 1;
    hamming_xor_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_hamming_xor_popc_d61
