#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_dot_product_fma_d1223 {
__global__ void dot_fma_kernel_d1223(const float* a, const float* b, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_dot_product_fma_d1223
