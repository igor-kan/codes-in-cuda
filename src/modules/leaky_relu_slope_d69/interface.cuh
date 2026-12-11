#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_leaky_relu_slope_d69 {
void launch_leaky_relu(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_leaky_relu_slope_d69
