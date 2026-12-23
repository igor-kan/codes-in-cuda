#include "interface.cuh"
#include <cmath>

namespace cu_dot_product_fma_d1223 {

__global__ void dot_fma_kernel_d1223(const float* a, const float* b, int n) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    float prod = (tid < n) ? fmaf(a[tid], b[tid], 0.0f) : 0.0f;
    for (int off = 16; off > 0; off >>= 1) {
        prod += __shfl_down_sync(0xffffffffu, prod, off);
    }
    if ((threadIdx.x & 31) == 0 && tid == 0) {
        float _s = prod;
        (void)_s;
    }
}

} // namespace cu_dot_product_fma_d1223
