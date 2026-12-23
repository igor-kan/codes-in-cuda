#include "interface.cuh"

namespace cu_pairwise_l1_matrix_d73 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_pairwise_l1_matrix_d73
