#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_reduce_sum_shfl_d1223::validate_grid_dim(0) == cu_reduce_sum_shfl_d1223::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_reduce_sum_shfl_d1223::reduce_sum_block_d1223<<<1, 256>>>(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
