#include "interface.cuh"
#include <cmath>

namespace cu_l2_normalize_rows_d72 {

constexpr int kRowThreads = 128;
constexpr float kNormEps = 1e-12f;

__global__ void l2_row_normalize_kernel(const float* __restrict__ in,
                                        float* __restrict__ out,
                                        int rows, int cols) {
    int row = blockIdx.x;
    if (row >= rows) return;
    float acc = 0.0f;
    for (int c = threadIdx.x; c < cols; c += blockDim.x) {
        float v = in[row * cols + c];
        acc += v * v;
    }
    __shared__ float sdata[kRowThreads];
    sdata[threadIdx.x] = acc;
    __syncthreads();
    for (int stride = kRowThreads / 2; stride > 0; stride >>= 1) {
        if (threadIdx.x < stride) {
            sdata[threadIdx.x] += sdata[threadIdx.x + stride];
        }
        __syncthreads();
    }
    __shared__ float inv_norm;
    if (threadIdx.x == 0) {
        float n2 = sdata[0];
        inv_norm = n2 > kNormEps ? rsqrtf(n2) : 0.0f;
    }
    __syncthreads();
    float scale = inv_norm;
    for (int c = threadIdx.x; c < cols; c += blockDim.x) {
        out[row * cols + c] = in[row * cols + c] * scale;
    }
}

void launch_l2_row_normalize(const float* d_in, float* d_out,
                             int rows, int cols) {
    if (rows <= 0 || cols <= 0) return;
    l2_row_normalize_kernel<<<rows, kRowThreads>>>(d_in, d_out, rows, cols);
}

} // namespace cu_l2_normalize_rows_d72
