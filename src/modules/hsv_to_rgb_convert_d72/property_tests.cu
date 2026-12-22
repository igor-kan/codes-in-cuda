#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_hsv_to_rgb_convert_d72::validate_grid_dim(0) == cu_hsv_to_rgb_convert_d72::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_hsv_to_rgb_convert_d72::launch_hsv_to_rgb(d_a, d_b, 64);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
