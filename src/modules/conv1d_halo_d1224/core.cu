#include "interface.cuh"
#include <cmath>

namespace cu_conv1d_halo_d1224 {

__global__ void conv1d_5tap_d1224(const float* in, float* out, int n) {
    __shared__ float sm[260];
    int tx = threadIdx.x;
    int gid = blockIdx.x * 256 + tx;
    sm[tx + 2] = (gid < n) ? in[gid] : 0.0f;
    if (tx < 2) {
        sm[tx] = (gid >= 2) ? in[gid - 2] : 0.0f;
        int ridx = gid + 256;
        sm[tx + 258] = (ridx < n) ? in[ridx] : 0.0f;
    }
    __syncthreads();
    if (gid < n) {
        out[gid] = 0.0625f * sm[tx] + 0.25f * sm[tx + 1] + 0.375f * sm[tx + 2]
                 + 0.25f * sm[tx + 3] + 0.0625f * sm[tx + 4];
    }
}

} // namespace cu_conv1d_halo_d1224
