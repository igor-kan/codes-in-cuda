#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_sigmoid_activation_fused_d66::validate_grid_dim(0) == cu_sigmoid_activation_fused_d66::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_sigmoid_activation_fused_d66::launch_sigmoid(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
