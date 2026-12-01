#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_bbox_iou_adjacent_d64 {
constexpr int WARP_SIZE = 32;
struct BoxIouCfg {
    int box_dims;
    int num_boxes;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_bbox_iou_adjacent_d64
