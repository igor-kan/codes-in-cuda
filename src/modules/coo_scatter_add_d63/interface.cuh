#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_coo_scatter_add_d63 {
void launch_coo_scatter_add(const float* d_values, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_coo_scatter_add_d63
