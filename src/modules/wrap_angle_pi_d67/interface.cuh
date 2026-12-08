#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_wrap_angle_pi_d67 {
void launch_wrap_angle(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_wrap_angle_pi_d67
