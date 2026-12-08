#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_l1_norm_block_reduce_d67 {
void launch_l1_norm(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_l1_norm_block_reduce_d67
