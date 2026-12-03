#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_polygon_shoelace_area_d65::validate_grid_dim(0) == cu_polygon_shoelace_area_d65::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_polygon_shoelace_area_d65::launch_shoelace_area(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
