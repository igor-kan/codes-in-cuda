#include "interface.cuh"
#include <cmath>

namespace cu_causal_conv1d_d63 {

constexpr int kCausalTaps = 4;

__constant__ float kCausalWeights[kCausalTaps] = {0.25f, 0.5f, 0.75f, 1.0f};

__global__ void causal_conv1d_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    float acc = 0.0f;
    for (int k = 0; k < kCausalTaps; ++k) {
        int j = i - k;
        if (j >= 0) {
            acc += kCausalWeights[k] * in[j];
        }
    }
    out[i] = acc;
}

void launch_causal_conv1d(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    causal_conv1d_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_causal_conv1d_d63
