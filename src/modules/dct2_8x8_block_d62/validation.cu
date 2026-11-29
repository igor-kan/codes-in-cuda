#include "interface.cuh"

namespace cu_dct2_8x8_block_d62 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_dct2_8x8_block_d62
