#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_sobel_gradient_magnitude_d63::validate_grid_dim(256) == cu_sobel_gradient_magnitude_d63::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_sobel_gradient_magnitude_d63::launch_sobel_gradient(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
