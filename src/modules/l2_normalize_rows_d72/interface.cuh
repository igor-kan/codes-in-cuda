#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_l2_normalize_rows_d72 {
void launch_l2_row_normalize(const float* d_in, float* d_out,
                             int rows, int cols);

KernelStatus validate_grid_dim(int n);
} // namespace cu_l2_normalize_rows_d72
