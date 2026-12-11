#include "interface.cuh"
#include <cmath>

namespace cu_signum_preserve_d69 {

__device__ __forceinline__ float signum(float x) {
    if (x > 0.0f) return 1.0f;
    if (x < 0.0f) return -1.0f;
    return 0.0f;
}

__global__ void signum_kernel(const float* __restrict__ in,
                              float* __restrict__ out,
                              int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = signum(in[i]);
}

void launch_signum(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    signum_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_signum_preserve_d69
