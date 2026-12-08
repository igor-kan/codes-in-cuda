#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_adjacent_diff_1d_d67 {
void launch_adjacent_diff(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_adjacent_diff_1d_d67
