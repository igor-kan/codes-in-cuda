#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_reverse_swap_d68 {
void launch_reverse(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_reverse_swap_d68
