#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_gray_code_decode_d62 {
void launch_gray_decode(const float* d_gray, float* d_bin, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_gray_code_decode_d62
