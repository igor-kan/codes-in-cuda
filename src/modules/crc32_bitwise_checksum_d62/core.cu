#include "interface.cuh"
#include <cmath>

namespace cu_crc32_bitwise_checksum_d62 {

#include "interface.cuh"

namespace cu_crc32_bitwise_checksum_d62 {

constexpr unsigned int kPolynomial = 0xEDB88320u;
constexpr unsigned int kSeed = 0xFFFFFFFFu;

__device__ __forceinline__ unsigned int crc32_byte(unsigned int crc, unsigned int byte) {
    crc ^= byte;
    for (int k = 0; k < 8; ++k) {
        unsigned int mask = static_cast<unsigned int>(-static_cast<int>(crc & 1u));
        crc = (crc >> 1) ^ (kPolynomial & mask);
    }
    return crc;
}

__global__ void crc32_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    unsigned int word = __float_as_uint(in[i]);
    unsigned int crc = kSeed;
    crc = crc32_byte(crc, word & 0xffu);
    crc = crc32_byte(crc, (word >> 8) & 0xffu);
    crc = crc32_byte(crc, (word >> 16) & 0xffu);
    crc = crc32_byte(crc, (word >> 24) & 0xffu);
    out[i] = __uint_as_float(~crc);
}

void launch_crc32(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    crc32_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_crc32_bitwise_checksum_d62

} // namespace cu_crc32_bitwise_checksum_d62
