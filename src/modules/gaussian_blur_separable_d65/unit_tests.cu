#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_gaussian_blur_separable_d65::validate_grid_dim(256) == cu_gaussian_blur_separable_d65::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_gaussian_blur_separable_d65::launch_gaussian_blur(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
