#include "interface.cuh"
#include <cmath>

namespace cu_sigmoid_exp_d68 {

__device__ __forceinline__ float logistic(float x) {
    return 1.0f / (1.0f + expf(-x));
}

__global__ void sigmoid_kernel(const float* __restrict__ in,
                               float* __restrict__ out,
                               int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = logistic(in[i]);
}

void launch_sigmoid(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    sigmoid_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_sigmoid_exp_d68
