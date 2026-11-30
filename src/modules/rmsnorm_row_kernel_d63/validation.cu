#include "interface.cuh"

namespace cu_rmsnorm_row_kernel_d63 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_rmsnorm_row_kernel_d63
