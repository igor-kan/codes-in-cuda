#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_signum_preserve_d69 {
void launch_signum(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_signum_preserve_d69
