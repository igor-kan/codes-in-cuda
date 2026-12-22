#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_label_smoothing_ce_d72 {
void launch_label_smoothing(const float* d_prob, const float* d_target,
                            float* d_loss, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_label_smoothing_ce_d72
