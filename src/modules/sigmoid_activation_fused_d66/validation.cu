#include "interface.cuh"

namespace cu_sigmoid_activation_fused_d66 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_sigmoid_activation_fused_d66
