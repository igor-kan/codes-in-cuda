#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_hamming_xor_popc_d61 {
void launch_hamming_xor(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_hamming_xor_popc_d61
