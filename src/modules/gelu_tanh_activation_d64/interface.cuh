#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_gelu_tanh_activation_d64 {
void launch_gelu_tanh(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_gelu_tanh_activation_d64
