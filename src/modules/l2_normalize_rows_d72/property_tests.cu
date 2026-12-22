#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_l2_normalize_rows_d72::validate_grid_dim(0) == cu_l2_normalize_rows_d72::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_l2_normalize_rows_d72::launch_l2_row_normalize(d_a, d_b, 64, 4);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
