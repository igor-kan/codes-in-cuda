#include "interface.cuh"

namespace cu_matrix_transpose_tiled_d66 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_matrix_transpose_tiled_d66
