#include "interface.cuh"

namespace cu_moving_median3_1d_d67 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_moving_median3_1d_d67
