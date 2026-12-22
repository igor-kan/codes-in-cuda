#include "interface.cuh"

namespace cu_l2_normalize_rows_d72 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_l2_normalize_rows_d72
