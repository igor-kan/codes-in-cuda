#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_bbox_iou_adjacent_d64 {
void launch_bbox_iou(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_bbox_iou_adjacent_d64
