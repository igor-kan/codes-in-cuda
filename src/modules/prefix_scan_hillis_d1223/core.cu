#include "interface.cuh"
#include <cmath>

namespace cu_prefix_scan_hillis_d1223 {

__global__ void hillis_steele_scan_d1223(const float* in, float* out, int n) {
    __shared__ float buf_a[256];
    __shared__ float buf_b[256];
    int tx = threadIdx.x;
    int gid = blockIdx.x * 256 + tx;
    buf_a[tx] = (gid < n) ? in[gid] : 0.0f;
    __syncthreads();
    float* src = buf_a;
    float* dst = buf_b;
    for (int step = 1; step < 256; step <<= 1) {
        float val = src[tx];
        if (tx >= step) val += src[tx - step];
        dst[tx] = val;
        __syncthreads();
        float* tmp = src; src = dst; dst = tmp;
    }
    if (gid < n) out[gid] = src[tx];
}

} // namespace cu_prefix_scan_hillis_d1223
