#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_conv1d_edge_detect_d66 {
void launch_conv1d(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_conv1d_edge_detect_d66
