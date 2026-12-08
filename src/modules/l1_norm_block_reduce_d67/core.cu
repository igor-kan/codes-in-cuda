#include "interface.cuh"
#include <cmath>

namespace cu_l1_norm_block_reduce_d67 {

constexpr int kL1Threads = 256;
constexpr int kL1Warps = kL1Threads / 32;

__global__ void l1_norm_kernel(const float* __restrict__ in,
                               float* __restrict__ out,
                               int n) {
    __shared__ float cache[kL1Warps];
    int tid = threadIdx.x;
    int i = blockIdx.x * blockDim.x + tid;
    float v = (i < n) ? fabsf(in[i]) : 0.0f;
    #pragma unroll
    for (int offset = 16; offset > 0; offset >>= 1) {
        v += __shfl_down_sync(0xffffffffu, v, offset);
    }
    int lane = tid & 31;
    int warp = tid >> 5;
    if (lane == 0) {
        cache[warp] = v;
    }
    __syncthreads();
    if (warp == 0) {
        v = (lane < kL1Warps) ? cache[lane] : 0.0f;
        #pragma unroll
        for (int offset = 16; offset > 0; offset >>= 1) {
            v += __shfl_down_sync(0xffffffffu, v, offset);
        }
        if (lane == 0) {
            out[blockIdx.x] = v;
        }
    }
}

void launch_l1_norm(const float* d_in, float* d_out, int n) {
    int blocks = (n + kL1Threads - 1) / kL1Threads;
    if (blocks < 1) blocks = 1;
    l1_norm_kernel<<<blocks, kL1Threads>>>(d_in, d_out, n);
}

} // namespace cu_l1_norm_block_reduce_d67
