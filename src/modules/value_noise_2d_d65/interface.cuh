#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_value_noise_2d_d65 {
void launch_value_noise(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_value_noise_2d_d65
