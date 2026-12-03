#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_distance_transform_1d_d65 {
void launch_distance_transform(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_distance_transform_1d_d65
