#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_soft_sign_activation_d67 {
void launch_softsign(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_soft_sign_activation_d67
