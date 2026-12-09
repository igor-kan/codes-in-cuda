#include "interface.cuh"
#include <cmath>

namespace cu_prefix_min_warp_d68 {

__global__ void prefix_min_kernel(const float* __restrict__ in,
                                  float* __restrict__ out,
                                  int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    int lane = threadIdx.x & 31;
    float v = i < n ? in[i] : 3.4e38f;
    #pragma unroll
    for (int d = 1; d < 32; d <<= 1) {
        float other = __shfl_up_sync(0xffffffffu, v, d);
        if (lane >= d && other < v) v = other;
    }
    if (i < n) out[i] = v;
}

void launch_prefix_min(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    prefix_min_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_prefix_min_warp_d68
