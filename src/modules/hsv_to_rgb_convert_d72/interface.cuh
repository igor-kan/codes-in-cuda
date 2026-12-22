#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_hsv_to_rgb_convert_d72 {
void launch_hsv_to_rgb(const float* d_hsv, float* d_rgb, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_hsv_to_rgb_convert_d72
