#include "interface.cuh"

namespace cu_hsv_to_rgb_convert_d72 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_hsv_to_rgb_convert_d72
