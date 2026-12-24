#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_rope_rotary_d1224::validate_grid_dim(0) == cu_rope_rotary_d1224::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_rope_rotary_d1224::rope_apply_kernel_d1224<<<1, 128>>>(d_a, d_b, 256, 3.0f);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
