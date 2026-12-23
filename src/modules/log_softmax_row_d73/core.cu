#include "interface.cuh"
#include <cmath>

namespace cu_log_softmax_row_d73 {

constexpr int kSoftmaxThreads = 128;

__global__ void log_softmax_row_kernel(const float* __restrict__ in,
                                       float* __restrict__ out,
                                       int rows, int cols) {
    int row = blockIdx.x;
    if (row >= rows) return;
    __shared__ float smax[kSoftmaxThreads];
    __shared__ float ssum[kSoftmaxThreads];
    float local_max = -3.402823466e+38f;
    for (int c = threadIdx.x; c < cols; c += blockDim.x) {
        local_max = fmaxf(local_max, in[row * cols + c]);
    }
    smax[threadIdx.x] = local_max;
    __syncthreads();
    for (int stride = kSoftmaxThreads / 2; stride > 0; stride >>= 1) {
        if (threadIdx.x < stride) {
            smax[threadIdx.x] = fmaxf(smax[threadIdx.x], smax[threadIdx.x + stride]);
        }
        __syncthreads();
    }
    float row_max = smax[0];
    float local_sum = 0.0f;
    for (int c = threadIdx.x; c < cols; c += blockDim.x) {
        local_sum += expf(in[row * cols + c] - row_max);
    }
    ssum[threadIdx.x] = local_sum;
    __syncthreads();
    for (int stride = kSoftmaxThreads / 2; stride > 0; stride >>= 1) {
        if (threadIdx.x < stride) {
            ssum[threadIdx.x] += ssum[threadIdx.x + stride];
        }
        __syncthreads();
    }
    float log_z = row_max + logf(ssum[0]);
    for (int c = threadIdx.x; c < cols; c += blockDim.x) {
        out[row * cols + c] = in[row * cols + c] - log_z;
    }
}

void launch_log_softmax(const float* d_in, float* d_out, int rows, int cols) {
    if (rows <= 0 || cols <= 0) return;
    log_softmax_row_kernel<<<rows, kSoftmaxThreads>>>(d_in, d_out, rows, cols);
}

} // namespace cu_log_softmax_row_d73
