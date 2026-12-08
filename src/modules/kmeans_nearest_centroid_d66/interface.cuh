#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_kmeans_nearest_centroid_d66 {
void launch_kmeans_assign(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_kmeans_nearest_centroid_d66
