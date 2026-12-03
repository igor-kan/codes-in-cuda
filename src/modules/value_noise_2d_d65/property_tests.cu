#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_value_noise_2d_d65::validate_grid_dim(0) == cu_value_noise_2d_d65::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_value_noise_2d_d65::launch_value_noise(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
