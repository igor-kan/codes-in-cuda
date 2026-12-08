#include "interface.cuh"
#include <cmath>

namespace cu_matrix_transpose_tiled_d66 {

constexpr int kTileN = 16;

__global__ void transpose_tile_kernel(const float* __restrict__ in,
                                      float* __restrict__ out,
                                      int rows) {
    __shared__ float tile[kTileN][kTileN + 1];
    int t = threadIdx.x;
    int tr = t / kTileN;
    int tc = t % kTileN;
    int r = blockIdx.x * kTileN + tr;
    float v = (r < rows) ? in[r * kTileN + tc] : 0.0f;
    tile[tr][tc] = v;
    __syncthreads();
    if (r >= rows) return;
    out[tc * rows + r] = tile[tr][tc];
}

void launch_matrix_transpose(const float* d_in, float* d_out, int n) {
    int rows = n / kTileN;
    int blocks = (rows + kTileN - 1) / kTileN;
    if (blocks < 1) blocks = 1;
    transpose_tile_kernel<<<blocks, kTileN * kTileN>>>(d_in, d_out, rows);
}

} // namespace cu_matrix_transpose_tiled_d66
