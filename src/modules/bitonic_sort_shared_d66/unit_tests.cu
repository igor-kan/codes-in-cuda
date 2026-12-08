#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_bitonic_sort_shared_d66::validate_grid_dim(256) == cu_bitonic_sort_shared_d66::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_bitonic_sort_shared_d66::launch_bitonic_sort(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
