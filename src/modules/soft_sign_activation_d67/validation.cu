#include "interface.cuh"

namespace cu_soft_sign_activation_d67 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_soft_sign_activation_d67
