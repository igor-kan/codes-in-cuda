#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_monte_carlo_pi_lcg_d61 {
void launch_monte_carlo_pi(const float* d_seed, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_monte_carlo_pi_lcg_d61
