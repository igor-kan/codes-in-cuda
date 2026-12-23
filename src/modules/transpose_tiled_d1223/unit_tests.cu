#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_transpose_tiled_d1223::validate_grid_dim(256) == cu_transpose_tiled_d1223::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_transpose_tiled_d1223::transpose_16x16_d1223<<<1, 256>>>(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
