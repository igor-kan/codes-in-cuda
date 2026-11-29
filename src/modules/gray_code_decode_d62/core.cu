#include "interface.cuh"
#include <cmath>

namespace cu_gray_code_decode_d62 {

#include "interface.cuh"

namespace cu_gray_code_decode_d62 {

__device__ __forceinline__ unsigned int gray_to_binary(unsigned int g) {
    g ^= g >> 16;
    g ^= g >> 8;
    g ^= g >> 4;
    g ^= g >> 2;
    g ^= g >> 1;
    return g;
}

__global__ void gray_decode_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    unsigned int code = __float_as_uint(in[i]);
    out[i] = __uint_as_float(gray_to_binary(code));
}

void launch_gray_decode(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    gray_decode_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_gray_code_decode_d62

} // namespace cu_gray_code_decode_d62
