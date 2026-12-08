#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_min_abs_warp_reduce_d66 {
void launch_min_abs(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_min_abs_warp_reduce_d66
