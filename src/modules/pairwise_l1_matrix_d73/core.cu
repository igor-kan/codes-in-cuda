#include "interface.cuh"
#include <cmath>

namespace cu_pairwise_l1_matrix_d73 {

__device__ __forceinline__ float l1_distance(float x, float y) {
    return fabsf(x - y);
}

__global__ void l1_matrix_kernel(const float* __restrict__ x,
                                 const float* __restrict__ y,
                                 float* __restrict__ out,
                                 int rows, int cols) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    int total = rows * cols;
    if (idx >= total) return;
    int r = idx / cols;
    int c = idx - r * cols;
    out[idx] = l1_distance(x[r], y[c]);
}

void launch_l1_matrix(const float* d_x, const float* d_y,
                      float* d_out, int rows, int cols) {
    int total = rows * cols;
    if (total <= 0) return;
    int blocks = (total + 255) / 256;
    l1_matrix_kernel<<<blocks, 256>>>(d_x, d_y, d_out, rows, cols);
}

} // namespace cu_pairwise_l1_matrix_d73
