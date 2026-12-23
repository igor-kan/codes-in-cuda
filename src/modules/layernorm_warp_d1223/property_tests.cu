#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_layernorm_warp_d1223::validate_grid_dim(0) == cu_layernorm_warp_d1223::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_layernorm_warp_d1223::layernorm_warp_kernel_d1223<<<1, 256>>>(d_a, d_b, 256, 1e-5f);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
