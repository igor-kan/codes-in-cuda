#include "interface.cuh"
#include <cmath>

namespace cu_newton_sqrt_batch_d61 {

__global__ void newton_sqrt_kernel(const float* __restrict__ in, float* __restrict__ out, int n, int iters) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    float a = in[i];
    if (!(a > 0.0f)) {
        out[i] = 0.0f;
        return;
    }
    float x = a > 1.0f ? a : 1.0f;
    for (int k = 0; k < iters; ++k) {
        x = 0.5f * (x + a / x);
    }
    out[i] = x;
}
void launch_newton_sqrt(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    newton_sqrt_kernel<<<blocks, 256>>>(d_in, d_out, n, 20);
}

} // namespace cu_newton_sqrt_batch_d61
