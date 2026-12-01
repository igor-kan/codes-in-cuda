#include "interface.cuh"

namespace cu_harris_corner_response_d64 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_harris_corner_response_d64
