#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_polygon_shoelace_area_d65 {
void launch_shoelace_area(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_polygon_shoelace_area_d65
