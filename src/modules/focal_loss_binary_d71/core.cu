#include "interface.cuh"
#include <cmath>

namespace cu_focal_loss_binary_d71 {

constexpr float kFocalAlpha = 0.25f;
constexpr float kFocalGamma = 2.0f;
constexpr float kFocalEps = 1e-7f;

__device__ __forceinline__ float focal_loss(float p, float t) {
    float pt = fmaxf(fminf(p, 1.0f - kFocalEps), kFocalEps);
    float mod = t > 0.5f ? pt : (1.0f - pt);
    return -kFocalAlpha * powf(1.0f - mod, kFocalGamma) * logf(mod);
}

__global__ void focal_loss_kernel(const float* __restrict__ prob,
                                  const float* __restrict__ target,
                                  float* __restrict__ loss,
                                  int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    loss[i] = focal_loss(prob[i], target[i]);
}

void launch_focal_loss(const float* d_prob, const float* d_target,
                       float* d_loss, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    focal_loss_kernel<<<blocks, 256>>>(d_prob, d_target, d_loss, n);
}

} // namespace cu_focal_loss_binary_d71
