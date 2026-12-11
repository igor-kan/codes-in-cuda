#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_swish_activation_d69 {
void launch_swish(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_swish_activation_d69
