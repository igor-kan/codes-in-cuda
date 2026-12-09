#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_squared_deviation_d68::validate_grid_dim(256) == cu_squared_deviation_d68::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_squared_deviation_d68::launch_squared_deviation(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
