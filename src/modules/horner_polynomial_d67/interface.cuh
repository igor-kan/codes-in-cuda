#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_horner_polynomial_d67 {
void launch_horner(const float* d_x, float* d_y, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_horner_polynomial_d67
