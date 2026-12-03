#include "interface.cuh"

namespace cu_value_noise_2d_d65 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_value_noise_2d_d65
