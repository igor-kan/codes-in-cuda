#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_integral_image_sat_d65 {
void launch_integral_image(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_integral_image_sat_d65
