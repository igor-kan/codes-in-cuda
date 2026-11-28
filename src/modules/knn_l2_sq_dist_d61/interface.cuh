#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_knn_l2_sq_dist_d61 {
void launch_knn_l2(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_knn_l2_sq_dist_d61
