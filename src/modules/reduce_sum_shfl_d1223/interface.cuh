#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_reduce_sum_shfl_d1223 {
__global__ void reduce_sum_block_d1223(const float* in, float* out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_reduce_sum_shfl_d1223
