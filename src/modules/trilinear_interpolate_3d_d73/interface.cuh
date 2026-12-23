#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_trilinear_interpolate_3d_d73 {
void launch_trilinear_3d(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_trilinear_interpolate_3d_d73
