#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_haar_wavelet_level_d62 {
void launch_haar_wavelet(const float* d_signal, float* d_bands, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_haar_wavelet_level_d62
