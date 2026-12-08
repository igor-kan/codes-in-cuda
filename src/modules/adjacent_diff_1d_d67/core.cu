#include "interface.cuh"
#include <cmath>

namespace cu_adjacent_diff_1d_d67 {

__global__ void adjacent_diff_kernel(const float* __restrict__ in,
                                     float* __restrict__ out,
                                     int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i + 1 >= n) {
        if (i < n) {
            out[i] = 0.0f;
        }
        return;
    }
    out[i] = in[i + 1] - in[i];
}

void launch_adjacent_diff(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    adjacent_diff_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_adjacent_diff_1d_d67
