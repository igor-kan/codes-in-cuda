#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_coo_scatter_add_d63::validate_grid_dim(0) == cu_coo_scatter_add_d63::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_coo_scatter_add_d63::launch_coo_scatter_add(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
