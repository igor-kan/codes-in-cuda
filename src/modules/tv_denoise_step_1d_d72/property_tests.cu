#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_tv_denoise_step_1d_d72::validate_grid_dim(0) == cu_tv_denoise_step_1d_d72::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_tv_denoise_step_1d_d72::launch_tv_denoise_step(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
