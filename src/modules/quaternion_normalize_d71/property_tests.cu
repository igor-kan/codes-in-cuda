#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_quaternion_normalize_d71::validate_grid_dim(0) == cu_quaternion_normalize_d71::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_quaternion_normalize_d71::launch_quat_normalize(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
