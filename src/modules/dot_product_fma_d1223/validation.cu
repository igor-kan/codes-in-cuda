#include "interface.cuh"

namespace cu_dot_product_fma_d1223 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_dot_product_fma_d1223
