#include "interface.cuh"

namespace cu_bilinear_downsample_d64 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_bilinear_downsample_d64
