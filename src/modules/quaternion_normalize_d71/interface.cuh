#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_quaternion_normalize_d71 {
void launch_quat_normalize(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_quaternion_normalize_d71
