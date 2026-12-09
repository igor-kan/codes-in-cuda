#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_squared_deviation_d68 {
void launch_squared_deviation(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_squared_deviation_d68
