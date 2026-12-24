#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_conv1d_halo_d1224 {
__global__ void conv1d_5tap_d1224(const float* in, float* out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_conv1d_halo_d1224
