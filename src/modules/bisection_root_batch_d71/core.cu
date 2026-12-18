#include "interface.cuh"
#include <cmath>

namespace cu_bisection_root_batch_d71 {

__device__ __forceinline__ float cubic_eval(float x) {
    return x * x * x - x - 1.0f;
}

__global__ void bisection_kernel(const float* __restrict__ lo,
                                 const float* __restrict__ hi,
                                 float* __restrict__ root,
                                 int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    float a = lo[i];
    float b = hi[i];
    for (int it = 0; it < 24; ++it) {
        float m = 0.5f * (a + b);
        if (cubic_eval(m) <= 0.0f) {
            a = m;
        } else {
            b = m;
        }
    }
    root[i] = 0.5f * (a + b);
}

void launch_bisection(const float* d_lo, const float* d_hi,
                      float* d_root, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    bisection_kernel<<<blocks, 256>>>(d_lo, d_hi, d_root, n);
}

} // namespace cu_bisection_root_batch_d71
