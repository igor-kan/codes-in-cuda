#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_maxpool2d_tile_d64 {
void launch_maxpool2d(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_maxpool2d_tile_d64
