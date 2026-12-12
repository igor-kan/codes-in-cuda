#include "interface.cuh"
#include <cmath>

namespace cu_mish_activation_d70 {

constexpr float kMishThreshold = 20.0f;

__device__ __forceinline__ float mish(float x) {
    if (x > kMishThreshold) return x;
    float sp = log1pf(expf(x));
    return x * tanhf(sp);
}

__global__ void mish_kernel(const float* __restrict__ in,
                            float* __restrict__ out,
                            int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = mish(in[i]);
}

void launch_mish(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    mish_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_mish_activation_d70
