#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_crc32_bitwise_checksum_d62 {
void launch_crc32(const float* d_words, float* d_crc, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_crc32_bitwise_checksum_d62
