#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_rmsnorm_row_kernel_d63 {
void launch_rmsnorm_row(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_rmsnorm_row_kernel_d63
