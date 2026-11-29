#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_dct2_8x8_block_d62::validate_grid_dim(256) == cu_dct2_8x8_block_d62::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_dct2_8x8_block_d62::launch_dct2_8x8(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
