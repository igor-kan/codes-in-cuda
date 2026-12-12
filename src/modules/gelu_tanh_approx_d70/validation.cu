#include "interface.cuh"

namespace cu_gelu_tanh_approx_d70 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_gelu_tanh_approx_d70
