#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_bitonic_block_sort_d63 {
void launch_bitonic_block_sort(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_bitonic_block_sort_d63
