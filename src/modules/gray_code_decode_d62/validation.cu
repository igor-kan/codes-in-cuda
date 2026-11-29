#include "interface.cuh"

namespace cu_gray_code_decode_d62 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_gray_code_decode_d62
