#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_prefix_min_warp_d68::validate_grid_dim(0) == cu_prefix_min_warp_d68::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_prefix_min_warp_d68::launch_prefix_min(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
