#include "interface.cuh"

namespace cu_cubic_hermite_segment_d72 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_cubic_hermite_segment_d72
