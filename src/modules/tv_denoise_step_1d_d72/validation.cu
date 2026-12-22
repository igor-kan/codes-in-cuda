#include "interface.cuh"

namespace cu_tv_denoise_step_1d_d72 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_tv_denoise_step_1d_d72
