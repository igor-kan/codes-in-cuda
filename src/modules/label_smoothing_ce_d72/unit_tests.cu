#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_label_smoothing_ce_d72::validate_grid_dim(256) == cu_label_smoothing_ce_d72::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_label_smoothing_ce_d72::launch_label_smoothing(d_a, d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
