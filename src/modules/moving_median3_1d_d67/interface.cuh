#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_moving_median3_1d_d67 {
void launch_median3(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_moving_median3_1d_d67
