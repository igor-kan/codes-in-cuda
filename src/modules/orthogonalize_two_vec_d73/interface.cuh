#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_orthogonalize_two_vec_d73 {
void launch_orthogonalize_pair(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_orthogonalize_two_vec_d73
