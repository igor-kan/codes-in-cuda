#include "interface.cuh"
#include <cmath>

namespace cu_wrap_angle_pi_d67 {

constexpr float kWrapTwoPi = 6.2831853071795864769f;

__device__ __forceinline__ float wrap_to_pi(float angle) {
    float r = fmodf(angle + 3.14159265358979323846f, kWrapTwoPi);
    r = (r < 0.0f) ? r + kWrapTwoPi : r;
    return r - 3.14159265358979323846f;
}

__global__ void wrap_angle_kernel(const float* __restrict__ in,
                                  float* __restrict__ out,
                                  int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = wrap_to_pi(in[i]);
}

void launch_wrap_angle(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    wrap_angle_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_wrap_angle_pi_d67
