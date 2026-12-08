#include "interface.cuh"

namespace cu_min_abs_warp_reduce_d66 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_min_abs_warp_reduce_d66
