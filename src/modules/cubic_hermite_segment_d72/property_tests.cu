#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_cubic_hermite_segment_d72::validate_grid_dim(0) == cu_cubic_hermite_segment_d72::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_cubic_hermite_segment_d72::launch_cubic_hermite(d_a, d_b, 32);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
