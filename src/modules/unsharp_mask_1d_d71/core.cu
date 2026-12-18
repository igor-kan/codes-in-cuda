#include "interface.cuh"
#include <cmath>

namespace cu_unsharp_mask_1d_d71 {

constexpr float kUnsharpAmount = 0.8f;

__device__ __forceinline__ int clamp_index(int i, int n) {
    if (i < 0) return 0;
    if (i >= n) return n - 1;
    return i;
}

__global__ void unsharp_kernel(const float* __restrict__ in,
                               float* __restrict__ out,
                               int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    float center = in[i];
    float blur = 0.25f * (in[clamp_index(i - 2, n)] + in[clamp_index(i - 1, n)] +
                          in[clamp_index(i + 1, n)] + in[clamp_index(i + 2, n)]);
    out[i] = center + kUnsharpAmount * (center - blur);
}

void launch_unsharp_mask(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    unsharp_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_unsharp_mask_1d_d71
