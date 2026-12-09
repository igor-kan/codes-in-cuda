#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_affine_scale_d68 {
void launch_affine(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_affine_scale_d68
