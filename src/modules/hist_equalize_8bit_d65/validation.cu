#include "interface.cuh"

namespace cu_hist_equalize_8bit_d65 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_hist_equalize_8bit_d65
