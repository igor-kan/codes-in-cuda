#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_rmsnorm_warp_d1224 {
__global__ void rmsnorm_warp_kernel_d1224(const float* x, float* out, int n, float eps);

KernelStatus validate_grid_dim(int n);
} // namespace cu_rmsnorm_warp_d1224
