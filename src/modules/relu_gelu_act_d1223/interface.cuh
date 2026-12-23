#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_relu_gelu_act_d1223 {
__global__ void gelu_approx_kernel_d1223(const float* in, float* out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_relu_gelu_act_d1223
