#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_log_softmax_row_d73 {
void launch_log_softmax(const float* d_in, float* d_out, int rows, int cols);

KernelStatus validate_grid_dim(int n);
} // namespace cu_log_softmax_row_d73
