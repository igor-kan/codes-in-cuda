#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_layernorm_warp_d1223 {
__global__ void layernorm_warp_kernel_d1223(const float* x, float* out, int n, float eps);

KernelStatus validate_grid_dim(int n);
} // namespace cu_layernorm_warp_d1223
