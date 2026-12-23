#include "interface.cuh"
#include <cmath>

namespace cu_relu_gelu_act_d1223 {

__global__ void gelu_approx_kernel_d1223(const float* in, float* out, int n) {
    const float kSqrt2OverPi = 0.7978845608f;
    const float kCubic = 0.044715f;
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    int stride = gridDim.x * blockDim.x;
    for (int i = idx; i < n; i += stride) {
        float x = in[i];
        float inner = kSqrt2OverPi * (x + kCubic * x * x * x);
        out[i] = 0.5f * x * (1.0f + tanhf(inner));
    }
}

} // namespace cu_relu_gelu_act_d1223
