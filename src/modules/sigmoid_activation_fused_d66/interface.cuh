#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_sigmoid_activation_fused_d66 {
void launch_sigmoid(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_sigmoid_activation_fused_d66
