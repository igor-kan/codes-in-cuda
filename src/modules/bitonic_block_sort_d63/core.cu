#include "interface.cuh"
#include <cmath>

namespace cu_bitonic_block_sort_d63 {

constexpr int kBitonicBlockSize = 256;
constexpr float kBitonicSentinel = 3.402823466e+38f;

__device__ __forceinline__ void bitonic_compare_swap(float* tile, int i, int j, bool ascending) {
    float a = tile[i];
    float b = tile[j];
    if ((a > b) == ascending) {
        tile[i] = b;
        tile[j] = a;
    }
}

__global__ void bitonic_block_sort_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    __shared__ float tile[kBitonicBlockSize];
    int base = blockIdx.x * kBitonicBlockSize;
    int t = threadIdx.x;
    tile[t] = (base + t < n) ? in[base + t] : kBitonicSentinel;
    __syncthreads();
    for (int size = 2; size <= kBitonicBlockSize; size <<= 1) {
        for (int stride = size >> 1; stride > 0; stride >>= 1) {
            int partner = t ^ stride;
            bool ascending = (t & size) == 0;
            if (partner > t) {
                bitonic_compare_swap(tile, t, partner, ascending);
            }
            __syncthreads();
        }
    }
    if (base + t < n) {
        out[base + t] = tile[t];
    }
}

void launch_bitonic_block_sort(const float* d_in, float* d_out, int n) {
    int blocks = (n + kBitonicBlockSize - 1) / kBitonicBlockSize;
    bitonic_block_sort_kernel<<<blocks, kBitonicBlockSize>>>(d_in, d_out, n);
}

} // namespace cu_bitonic_block_sort_d63
