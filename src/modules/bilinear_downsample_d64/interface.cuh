#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_bilinear_downsample_d64 {
void launch_bilinear_downsample(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_bilinear_downsample_d64
