#include "interface.cuh"
#include <cmath>

namespace cu_coo_scatter_add_d63 {

constexpr int kCooBuckets = 64;
constexpr unsigned int kCooGolden = 2654435761u;

__global__ void coo_scatter_add_kernel(const float* __restrict__ values, float* __restrict__ out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    unsigned int bucket = (static_cast<unsigned int>(i) * kCooGolden) % kCooBuckets;
    atomicAdd(&out[bucket], values[i]);
}

void launch_coo_scatter_add(const float* d_values, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    coo_scatter_add_kernel<<<blocks, 256>>>(d_values, d_out, n);
}

} // namespace cu_coo_scatter_add_d63
