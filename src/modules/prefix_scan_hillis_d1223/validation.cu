#include "interface.cuh"

namespace cu_prefix_scan_hillis_d1223 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_prefix_scan_hillis_d1223
