#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_bisection_root_batch_d71 {
void launch_bisection(const float* d_lo, const float* d_hi,
                      float* d_root, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_bisection_root_batch_d71
