#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_cubic_bezier_pack_d61 {
void launch_cubic_bezier(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_cubic_bezier_pack_d61
