#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_dot_product_fma_d1223::validate_grid_dim(0) == cu_dot_product_fma_d1223::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_dot_product_fma_d1223::dot_fma_kernel_d1223<<<1, 256>>>(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
