#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_causal_conv1d_d63 {
void launch_causal_conv1d(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_causal_conv1d_d63
