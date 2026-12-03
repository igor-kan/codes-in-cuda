#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_gaussian_blur_separable_d65 {
void launch_gaussian_blur(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_gaussian_blur_separable_d65
