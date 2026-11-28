#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_newton_sqrt_batch_d61 {
void launch_newton_sqrt(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_newton_sqrt_batch_d61
