#include "interface.cuh"
#include <cmath>

namespace cu_blelloch_excl_d1224 {

__global__ void blelloch_excl_256_d1224(const float* in, float* out, int n) {
    __shared__ float temp[256];
    int tx = threadIdx.x;
    int gid = blockIdx.x * 256 + tx;
    temp[tx] = (gid < n) ? in[gid] : 0.0f;
    __syncthreads();
    for (int stride = 1; stride < 256; stride <<= 1) {
        int idx = (tx + 1) * (stride << 1) - 1;
        if (idx < 256) temp[idx] += temp[idx - stride];
        __syncthreads();
    }
    if (tx == 0) temp[255] = 0.0f;
    __syncthreads();
    for (int stride = 128; stride > 0; stride >>= 1) {
        int idx = (tx + 1) * (stride << 1) - 1;
        if (idx < 256) {
            float t = temp[idx - stride];
            temp[idx - stride] = temp[idx];
            temp[idx] += t;
        }
        __syncthreads();
    }
    if (gid < n) out[gid] = temp[tx];
}

} // namespace cu_blelloch_excl_d1224
