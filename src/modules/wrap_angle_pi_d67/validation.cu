#include "interface.cuh"

namespace cu_wrap_angle_pi_d67 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_wrap_angle_pi_d67
