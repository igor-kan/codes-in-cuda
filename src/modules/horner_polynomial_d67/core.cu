#include "interface.cuh"
#include <cmath>

namespace cu_horner_polynomial_d67 {

__device__ __forceinline__ float horner_cubic(float x) {
    float acc = 1.5f;
    acc = acc * x - 0.5f;
    acc = acc * x + 2.25f;
    acc = acc * x + 0.75f;
    return acc;
}

__global__ void horner_kernel(const float* __restrict__ x,
                              float* __restrict__ y,
                              int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    y[i] = horner_cubic(x[i]);
}

void launch_horner(const float* d_x, float* d_y, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    horner_kernel<<<blocks, 256>>>(d_x, d_y, n);
}

} // namespace cu_horner_polynomial_d67
