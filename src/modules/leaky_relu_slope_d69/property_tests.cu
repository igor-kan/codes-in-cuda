#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_leaky_relu_slope_d69::validate_grid_dim(0) == cu_leaky_relu_slope_d69::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_leaky_relu_slope_d69::launch_leaky_relu(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
