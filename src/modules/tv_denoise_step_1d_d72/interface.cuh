#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_tv_denoise_step_1d_d72 {
void launch_tv_denoise_step(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_tv_denoise_step_1d_d72
