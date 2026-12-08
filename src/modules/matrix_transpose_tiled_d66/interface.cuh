#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_matrix_transpose_tiled_d66 {
void launch_matrix_transpose(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_matrix_transpose_tiled_d66
