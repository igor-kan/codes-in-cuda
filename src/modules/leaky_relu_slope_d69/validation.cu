#include "interface.cuh"

namespace cu_leaky_relu_slope_d69 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_leaky_relu_slope_d69
