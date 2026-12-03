#include "interface.cuh"

namespace cu_polygon_shoelace_area_d65 {

KernelStatus validate_grid_dim(int n) {
    if (n <= 0) {
        return KernelStatus::InvalidDimension;
    }
    return KernelStatus::Ok;
}

} // namespace cu_polygon_shoelace_area_d65
