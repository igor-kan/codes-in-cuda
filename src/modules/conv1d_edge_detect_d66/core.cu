#include "interface.cuh"
#include <cmath>

namespace cu_conv1d_edge_detect_d66 {

__device__ __forceinline__ int conv_clamp(int v, int hi) {
    return v < 0 ? 0 : (v > hi ? hi : v);
}

__global__ void conv1d_kernel(const float* __restrict__ in,
                              float* __restrict__ out,
                              int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    float acc = 0.0f;
    acc += -1.0f * in[conv_clamp(i - 2, n - 1)];
    acc += -2.0f * in[conv_clamp(i - 1, n - 1)];
    acc +=  2.0f * in[conv_clamp(i + 1, n - 1)];
    acc +=  1.0f * in[conv_clamp(i + 2, n - 1)];
    out[i] = fabsf(acc);
}

void launch_conv1d(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    conv1d_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_conv1d_edge_detect_d66
