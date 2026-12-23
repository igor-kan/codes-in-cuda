#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_poisson_pmf_batch_d73 {
void launch_poisson_pmf(const float* d_k, const float* d_lambda, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_poisson_pmf_batch_d73
