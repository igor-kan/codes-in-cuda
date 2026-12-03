#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_integral_image_sat_d65::validate_grid_dim(0) == cu_integral_image_sat_d65::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_integral_image_sat_d65::launch_integral_image(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
