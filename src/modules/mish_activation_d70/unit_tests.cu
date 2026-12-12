#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_mish_activation_d70::validate_grid_dim(256) == cu_mish_activation_d70::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_mish_activation_d70::launch_mish(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
