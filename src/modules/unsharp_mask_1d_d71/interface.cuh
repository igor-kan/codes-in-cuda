#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_unsharp_mask_1d_d71 {
void launch_unsharp_mask(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_unsharp_mask_1d_d71
