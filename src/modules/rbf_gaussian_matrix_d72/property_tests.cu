#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_rbf_gaussian_matrix_d72::validate_grid_dim(0) == cu_rbf_gaussian_matrix_d72::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_rbf_gaussian_matrix_d72::launch_rbf_matrix(d_a, d_a, d_b, 16, 16);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
