#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_bitonic_sort_shared_d66 {
void launch_bitonic_sort(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_bitonic_sort_shared_d66
