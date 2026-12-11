#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_elu_activation_d69 {
void launch_elu(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_elu_activation_d69
