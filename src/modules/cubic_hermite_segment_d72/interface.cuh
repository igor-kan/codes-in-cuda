#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_cubic_hermite_segment_d72 {
void launch_cubic_hermite(const float* d_segments, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_cubic_hermite_segment_d72
