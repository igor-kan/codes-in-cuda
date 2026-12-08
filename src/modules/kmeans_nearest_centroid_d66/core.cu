#include "interface.cuh"
#include <cmath>

namespace cu_kmeans_nearest_centroid_d66 {

constexpr int kCentroids = 4;

__device__ __forceinline__ int nearest_center(float x) {
    float centers[kCentroids];
    centers[0] = 0.0f;
    centers[1] = 1.0f;
    centers[2] = 2.0f;
    centers[3] = 3.0f;
    int best = 0;
    float best_dist = fabsf(x - centers[0]);
    #pragma unroll
    for (int c = 1; c < kCentroids; ++c) {
        float d = fabsf(x - centers[c]);
        if (d < best_dist) {
            best_dist = d;
            best = c;
        }
    }
    return best;
}

__global__ void assign_kernel(const float* __restrict__ in,
                              float* __restrict__ out,
                              int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = static_cast<float>(nearest_center(in[i]));
}

void launch_kmeans_assign(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    assign_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_kmeans_nearest_centroid_d66
