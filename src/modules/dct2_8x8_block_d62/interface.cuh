#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_dct2_8x8_block_d62 {
void launch_dct2_8x8(const float* d_image, float* d_coeffs, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_dct2_8x8_block_d62
