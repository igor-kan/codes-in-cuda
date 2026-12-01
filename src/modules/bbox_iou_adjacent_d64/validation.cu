#include "interface.cuh"

namespace cu_bbox_iou_adjacent_d64 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_bbox_iou_adjacent_d64
