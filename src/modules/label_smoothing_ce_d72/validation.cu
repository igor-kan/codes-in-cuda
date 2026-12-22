#include "interface.cuh"

namespace cu_label_smoothing_ce_d72 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_label_smoothing_ce_d72
