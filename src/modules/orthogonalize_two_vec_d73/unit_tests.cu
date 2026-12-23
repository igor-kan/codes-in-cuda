#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_orthogonalize_two_vec_d73::validate_grid_dim(256) == cu_orthogonalize_two_vec_d73::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_orthogonalize_two_vec_d73::launch_orthogonalize_pair(d_a, d_b, 64);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
