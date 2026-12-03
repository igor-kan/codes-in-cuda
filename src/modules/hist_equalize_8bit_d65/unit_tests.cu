#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_hist_equalize_8bit_d65::validate_grid_dim(256) == cu_hist_equalize_8bit_d65::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_hist_equalize_8bit_d65::launch_hist_equalize(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
