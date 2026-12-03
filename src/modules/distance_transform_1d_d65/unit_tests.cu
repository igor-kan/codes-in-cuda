#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_distance_transform_1d_d65::validate_grid_dim(256) == cu_distance_transform_1d_d65::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_distance_transform_1d_d65::launch_distance_transform(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
