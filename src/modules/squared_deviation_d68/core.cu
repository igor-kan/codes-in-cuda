#include "interface.cuh"
#include <cmath>

namespace cu_squared_deviation_d68 {

constexpr float kDeviationTarget = 1.5f;

__global__ void squared_deviation_kernel(const float* __restrict__ in,
                                        float* __restrict__ out,
                                        int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    float diff = in[i] - kDeviationTarget;
    out[i] = diff * diff;
}

void launch_squared_deviation(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    squared_deviation_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_squared_deviation_d68
