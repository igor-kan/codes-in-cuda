#include "interface.cuh"
#include <cmath>

namespace cu_murmur3_avalanche_mix_d62 {

#include "interface.cuh"

namespace cu_murmur3_avalanche_mix_d62 {

__device__ __forceinline__ unsigned int murmur3_finalize(unsigned int h) {
    h ^= h >> 16;
    h *= 0x85ebca6bu;
    h ^= h >> 13;
    h *= 0xc2b2ae35u;
    h ^= h >> 16;
    return h;
}

__global__ void murmur3_mix_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    unsigned int key = __float_as_uint(in[i]) ^ (static_cast<unsigned int>(i) * 0x9e3779b9u + 0x7f4a7c15u);
    out[i] = __uint_as_float(murmur3_finalize(key));
}

void launch_murmur3_mix(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    murmur3_mix_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_murmur3_avalanche_mix_d62

} // namespace cu_murmur3_avalanche_mix_d62
