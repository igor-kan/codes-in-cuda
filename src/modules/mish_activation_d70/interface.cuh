#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_mish_activation_d70 {
void launch_mish(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_mish_activation_d70
