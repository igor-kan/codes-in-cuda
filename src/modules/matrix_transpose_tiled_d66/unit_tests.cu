#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_matrix_transpose_tiled_d66::validate_grid_dim(256) == cu_matrix_transpose_tiled_d66::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_matrix_transpose_tiled_d66::launch_matrix_transpose(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
