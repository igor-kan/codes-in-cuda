#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_prefix_scan_hillis_d1223 {
__global__ void hillis_steele_scan_d1223(const float* in, float* out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_prefix_scan_hillis_d1223
