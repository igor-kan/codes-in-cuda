#include "interface.cuh"

namespace cu_median_filter_3x3_d64 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_median_filter_3x3_d64
