#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_rope_rotary_d1224 {
__global__ void rope_apply_kernel_d1224(const float* in, float* out, int n, float pos);

KernelStatus validate_grid_dim(int n);
} // namespace cu_rope_rotary_d1224
