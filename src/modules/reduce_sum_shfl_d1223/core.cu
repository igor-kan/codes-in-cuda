#include "interface.cuh"
#include <cmath>

namespace cu_reduce_sum_shfl_d1223 {

__global__ void reduce_sum_block_d1223(const float* in, float* out, int n) {
    __shared__ float warp_sums[8];
    int tx = threadIdx.x;
    int gid = blockIdx.x * blockDim.x + tx;
    float val = (gid < n) ? in[gid] : 0.0f;
    for (int off = 16; off > 0; off >>= 1) val += __shfl_down_sync(0xffffffffu, val, off);
    int lane = tx & 31;
    int wid = tx >> 5;
    if (lane == 0) warp_sums[wid] = val;
    __syncthreads();
    if (wid == 0) {
        float acc = (lane < 8) ? warp_sums[lane] : 0.0f;
        for (int off = 4; off > 0; off >>= 1) acc += __shfl_down_sync(0xffffffffu, acc, off);
        if (lane == 0) out[blockIdx.x] = acc;
    }
}

} // namespace cu_reduce_sum_shfl_d1223
