#include "interface.cuh"
#include <cmath>

namespace cu_knn_l2_sq_dist_d61 {

__global__ void knn_l2_kernel(const float* __restrict__ pts, float* __restrict__ out, int count, float qx, float qy) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= count) return;
    float dx = pts[2 * i] - qx;
    float dy = pts[2 * i + 1] - qy;
    out[i] = dx * dx + dy * dy;
}
void launch_knn_l2(const float* d_in, float* d_out, int n) {
    int count = n / 2;
    int blocks = (count + 255) / 256;
    if (blocks < 1) blocks = 1;
    knn_l2_kernel<<<blocks, 256>>>(d_in, d_out, count, 0.5f, 0.5f);
}

} // namespace cu_knn_l2_sq_dist_d61
