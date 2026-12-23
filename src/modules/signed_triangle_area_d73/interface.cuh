#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_signed_triangle_area_d73 {
void launch_signed_triangle_area(const float* d_tri, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_signed_triangle_area_d73
