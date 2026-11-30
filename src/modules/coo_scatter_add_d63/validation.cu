#include "interface.cuh"

namespace cu_coo_scatter_add_d63 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_coo_scatter_add_d63
