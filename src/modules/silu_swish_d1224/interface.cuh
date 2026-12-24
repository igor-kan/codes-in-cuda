#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_silu_swish_d1224 {
__global__ void silu_kernel_d1224(const float* in, float* out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_silu_swish_d1224
