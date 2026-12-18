#include "interface.cuh"

namespace cu_unsharp_mask_1d_d71 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_unsharp_mask_1d_d71
