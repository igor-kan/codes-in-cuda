#include "interface.cuh"
#include <cmath>

namespace cu_rbf_gaussian_matrix_d72 {

constexpr float kRbfGamma = 0.5f;

__device__ __forceinline__ float rbf_entry(float x, float y) {
    float diff = x - y;
    return expf(-kRbfGamma * diff * diff);
}

__global__ void rbf_matrix_kernel(const float* __restrict__ x,
                                  const float* __restrict__ y,
                                  float* __restrict__ out,
                                  int rows, int cols) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    int total = rows * cols;
    if (idx >= total) return;
    int r = idx / cols;
    int c = idx - r * cols;
    out[idx] = rbf_entry(x[r], y[c]);
}

void launch_rbf_matrix(const float* d_x, const float* d_y,
                       float* d_out, int rows, int cols) {
    int total = rows * cols;
    if (total <= 0) return;
    int blocks = (total + 255) / 256;
    rbf_matrix_kernel<<<blocks, 256>>>(d_x, d_y, d_out, rows, cols);
}

} // namespace cu_rbf_gaussian_matrix_d72
