#include "interface.cuh"
#include <cmath>

namespace cu_quaternion_normalize_d71 {

constexpr float kQuatEps = 1e-12f;

__device__ __forceinline__ void normalize_quat(const float* q, float* out) {
    float n2 = q[0] * q[0] + q[1] * q[1] + q[2] * q[2] + q[3] * q[3];
    float inv = n2 > kQuatEps ? rsqrtf(n2) : 1.0f;
    out[0] = q[0] * inv;
    out[1] = q[1] * inv;
    out[2] = q[2] * inv;
    out[3] = q[3] * inv;
}

__global__ void quat_normalize_kernel(const float* __restrict__ in,
                                      float* __restrict__ out,
                                      int n) {
    int b = blockIdx.x * blockDim.x + threadIdx.x;
    if (b >= n) return;
    normalize_quat(in + 4 * b, out + 4 * b);
}

void launch_quat_normalize(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    quat_normalize_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_quaternion_normalize_d71
