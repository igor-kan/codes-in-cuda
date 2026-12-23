#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_log_softmax_row_d73::validate_grid_dim(256) == cu_log_softmax_row_d73::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_log_softmax_row_d73::launch_log_softmax(d_a, d_b, 32, 4);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
