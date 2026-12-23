#include "interface.cuh"
#include <cmath>

namespace cu_transpose_tiled_d1223 {

__global__ void transpose_16x16_d1223(const float* in, float* out, int n) {
    __shared__ float tile[16][17];
    int tx = threadIdx.x;
    int r = tx >> 4;
    int c = tx & 15;
    int gid = blockIdx.x * 256 + tx;
    tile[r][c] = (gid < n) ? in[gid] : 0.0f;
    __syncthreads();
    int tr = c * 16 + r;
    int dst = blockIdx.x * 256 + tr;
    if (dst < n) out[dst] = tile[r][c];
}

} // namespace cu_transpose_tiled_d1223
