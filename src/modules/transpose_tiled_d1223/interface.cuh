#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_transpose_tiled_d1223 {
__global__ void transpose_16x16_d1223(const float* in, float* out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_transpose_tiled_d1223
