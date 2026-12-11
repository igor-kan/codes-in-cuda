#include "interface.cuh"

namespace cu_signum_preserve_d69 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_signum_preserve_d69
