#include "interface.cuh"
#include <cmath>

namespace cu_label_smoothing_ce_d72 {

constexpr float kSmoothEps = 0.1f;
constexpr float kSmoothClasses = 10.0f;

__device__ __forceinline__ float smooth_cross_entropy(float p, float t) {
    float q = (1.0f - kSmoothEps) * t + kSmoothEps / kSmoothClasses;
    float pc = fmaxf(fminf(p, 1.0f), 1e-7f);
    return -q * logf(pc);
}

__global__ void label_smoothing_kernel(const float* __restrict__ prob,
                                       const float* __restrict__ target,
                                       float* __restrict__ loss,
                                       int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    loss[i] = smooth_cross_entropy(prob[i], target[i]);
}

void launch_label_smoothing(const float* d_prob, const float* d_target,
                            float* d_loss, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    label_smoothing_kernel<<<blocks, 256>>>(d_prob, d_target, d_loss, n);
}

} // namespace cu_label_smoothing_ce_d72
