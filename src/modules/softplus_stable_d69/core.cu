#include "interface.cuh"
#include <cmath>

namespace cu_softplus_stable_d69 {

constexpr float kSoftplusThreshold = 20.0f;

__device__ __forceinline__ float softplus(float x) {
    return x > kSoftplusThreshold ? x : log1pf(expf(x));
}

__global__ void softplus_kernel(const float* __restrict__ in,
                                float* __restrict__ out,
                                int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = softplus(in[i]);
}

void launch_softplus(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    softplus_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_softplus_stable_d69
