#include "interface.cuh"
#include <cmath>

namespace cu_silu_swish_d1224 {

__global__ void silu_kernel_d1224(const float* in, float* out, int n) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    int stride = gridDim.x * blockDim.x;
    for (int i = idx; i < n; i += stride) {
        float x = in[i];
        out[i] = x / (1.0f + expf(-x));
    }
}

} // namespace cu_silu_swish_d1224
