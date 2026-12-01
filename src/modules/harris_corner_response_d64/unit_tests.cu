#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_harris_corner_response_d64::validate_grid_dim(256) == cu_harris_corner_response_d64::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_harris_corner_response_d64::launch_harris_response(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
