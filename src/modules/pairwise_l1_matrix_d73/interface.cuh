#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_pairwise_l1_matrix_d73 {
void launch_l1_matrix(const float* d_x, const float* d_y, float* d_out, int rows, int cols);

KernelStatus validate_grid_dim(int n);
} // namespace cu_pairwise_l1_matrix_d73
