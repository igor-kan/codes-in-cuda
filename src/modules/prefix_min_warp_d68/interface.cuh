#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_prefix_min_warp_d68 {
void launch_prefix_min(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_prefix_min_warp_d68
