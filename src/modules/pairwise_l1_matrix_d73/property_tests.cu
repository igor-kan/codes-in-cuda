#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_pairwise_l1_matrix_d73::validate_grid_dim(0) == cu_pairwise_l1_matrix_d73::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_pairwise_l1_matrix_d73::launch_l1_matrix(d_a, d_a, d_b, 16, 16);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
