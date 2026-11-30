#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_sobel_gradient_magnitude_d63 {
void launch_sobel_gradient(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_sobel_gradient_magnitude_d63
