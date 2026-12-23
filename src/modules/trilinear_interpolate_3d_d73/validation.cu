#include "interface.cuh"

namespace cu_trilinear_interpolate_3d_d73 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_trilinear_interpolate_3d_d73
