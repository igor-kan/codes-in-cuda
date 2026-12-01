#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_harris_corner_response_d64 {
void launch_harris_response(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_harris_corner_response_d64
