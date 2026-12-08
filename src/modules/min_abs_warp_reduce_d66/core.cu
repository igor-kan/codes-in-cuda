#include "interface.cuh"
#include <cmath>

namespace cu_min_abs_warp_reduce_d66 {

constexpr int kReduceThreads = 256;
constexpr int kReduceWarps = kReduceThreads / 32;

__global__ void min_abs_kernel(const float* __restrict__ in,
                               float* __restrict__ out,
                               int n) {
    __shared__ float cache[kReduceWarps];
    int tid = threadIdx.x;
    int i = blockIdx.x * blockDim.x + tid;
    float v = (i < n) ? fabsf(in[i]) : 1e30f;
    #pragma unroll
    for (int offset = 16; offset > 0; offset >>= 1) {
        v = fminf(v, __shfl_down_sync(0xffffffffu, v, offset));
    }
    int lane = tid & 31;
    int warp = tid >> 5;
    if (lane == 0) {
        cache[warp] = v;
    }
    __syncthreads();
    if (warp == 0) {
        v = (lane < kReduceWarps) ? cache[lane] : 1e30f;
        #pragma unroll
        for (int offset = 16; offset > 0; offset >>= 1) {
            v = fminf(v, __shfl_down_sync(0xffffffffu, v, offset));
        }
        if (lane == 0) {
            out[blockIdx.x] = v;
        }
    }
}

void launch_min_abs(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    min_abs_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_min_abs_warp_reduce_d66
