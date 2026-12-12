#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_relu6_bounded_d70 {
void launch_relu6(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_relu6_bounded_d70
