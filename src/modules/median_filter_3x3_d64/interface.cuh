#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_median_filter_3x3_d64 {
void launch_median3x3(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_median_filter_3x3_d64
