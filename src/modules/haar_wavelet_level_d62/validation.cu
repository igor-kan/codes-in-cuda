#include "interface.cuh"

namespace cu_haar_wavelet_level_d62 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_haar_wavelet_level_d62
