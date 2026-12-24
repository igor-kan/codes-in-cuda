#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_blelloch_excl_d1224 {
__global__ void blelloch_excl_256_d1224(const float* in, float* out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_blelloch_excl_d1224
