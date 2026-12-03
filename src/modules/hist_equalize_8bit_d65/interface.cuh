#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_hist_equalize_8bit_d65 {
void launch_hist_equalize(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_hist_equalize_8bit_d65
