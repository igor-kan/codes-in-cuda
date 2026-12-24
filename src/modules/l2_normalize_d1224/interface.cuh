#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_l2_normalize_d1224 {
__global__ void l2_norm_warp_d1224(const float* in, float* out, int n, float eps);

KernelStatus validate_grid_dim(int n);
} // namespace cu_l2_normalize_d1224
