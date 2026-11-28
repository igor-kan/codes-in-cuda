#include "interface.cuh"

namespace cu_cubic_bezier_pack_d61 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_cubic_bezier_pack_d61
