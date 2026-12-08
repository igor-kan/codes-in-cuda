#include "interface.cuh"

namespace cu_l1_norm_block_reduce_d67 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_l1_norm_block_reduce_d67
