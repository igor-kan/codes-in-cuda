#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_focal_loss_binary_d71::validate_grid_dim(256) == cu_focal_loss_binary_d71::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_focal_loss_binary_d71::launch_focal_loss(d_a, d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
