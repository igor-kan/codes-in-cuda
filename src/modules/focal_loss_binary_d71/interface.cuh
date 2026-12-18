#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_focal_loss_binary_d71 {
void launch_focal_loss(const float* d_prob, const float* d_target,
                       float* d_loss, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_focal_loss_binary_d71
