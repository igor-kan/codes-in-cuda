#include "interface.cuh"

namespace cu_quaternion_normalize_d71 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_quaternion_normalize_d71
