#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_median_filter_3x3_d64::validate_grid_dim(0) == cu_median_filter_3x3_d64::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_median_filter_3x3_d64::launch_median3x3(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
