#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_moving_median3_1d_d67::validate_grid_dim(0) == cu_moving_median3_1d_d67::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_moving_median3_1d_d67::launch_median3(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
