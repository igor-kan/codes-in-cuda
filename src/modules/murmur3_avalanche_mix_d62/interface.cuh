#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_murmur3_avalanche_mix_d62 {
void launch_murmur3_mix(const float* d_keys, float* d_hashes, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_murmur3_avalanche_mix_d62
