#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_trilinear_interpolate_3d_d73::validate_grid_dim(0) == cu_trilinear_interpolate_3d_d73::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_trilinear_interpolate_3d_d73::launch_trilinear_3d(d_a, d_b, 64);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
