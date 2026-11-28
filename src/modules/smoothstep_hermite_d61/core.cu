#include "interface.cuh"
#include <cmath>

namespace cu_smoothstep_hermite_d61 {

__global__ void smoothstep_kernel(const float* __restrict__ in, float* __restrict__ out, int n, float edge0, float edge1) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    float denom = edge1 - edge0;
    float t = denom > 0.0f ? (in[i] - edge0) / denom : 0.0f;
    t = fminf(fmaxf(t, 0.0f), 1.0f);
    out[i] = t * t * (3.0f - 2.0f * t);
}
void launch_smoothstep(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    smoothstep_kernel<<<blocks, 256>>>(d_in, d_out, n, 0.0f, 1.0f);
}

} // namespace cu_smoothstep_hermite_d61
