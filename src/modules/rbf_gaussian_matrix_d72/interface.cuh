#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_rbf_gaussian_matrix_d72 {
void launch_rbf_matrix(const float* d_x, const float* d_y,
                       float* d_out, int rows, int cols);

KernelStatus validate_grid_dim(int n);
} // namespace cu_rbf_gaussian_matrix_d72
