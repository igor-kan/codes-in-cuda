#include "interface.cuh"
#include <cmath>

namespace cu_orthogonalize_two_vec_d73 {

constexpr float kOrthEps = 1e-12f;

__global__ void orthogonalize_pair_kernel(const float* __restrict__ in,
                                          float* __restrict__ out,
                                          int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    float a0 = in[4 * i];
    float a1 = in[4 * i + 1];
    float b0 = in[4 * i + 2];
    float b1 = in[4 * i + 3];
    float na = sqrtf(a0 * a0 + a1 * a1);
    float inv_a = na > kOrthEps ? 1.0f / na : 0.0f;
    float u0 = a0 * inv_a;
    float u1 = a1 * inv_a;
    float proj = b0 * u0 + b1 * u1;
    float r0 = b0 - proj * u0;
    float r1 = b1 - proj * u1;
    float nr = sqrtf(r0 * r0 + r1 * r1);
    float inv_r = nr > kOrthEps ? 1.0f / nr : 0.0f;
    out[4 * i] = u0;
    out[4 * i + 1] = u1;
    out[4 * i + 2] = r0 * inv_r;
    out[4 * i + 3] = r1 * inv_r;
}

void launch_orthogonalize_pair(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    orthogonalize_pair_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_orthogonalize_two_vec_d73
