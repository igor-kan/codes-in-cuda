#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_l1_norm_block_reduce_d67::validate_grid_dim(0) == cu_l1_norm_block_reduce_d67::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_l1_norm_block_reduce_d67::launch_l1_norm(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
