#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_smoothstep_hermite_d61 {
void launch_smoothstep(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_smoothstep_hermite_d61
