#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_relu6_bounded_d70::validate_grid_dim(256) == cu_relu6_bounded_d70::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_relu6_bounded_d70::launch_relu6(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
