#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_poisson_pmf_batch_d73::validate_grid_dim(0) == cu_poisson_pmf_batch_d73::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_poisson_pmf_batch_d73::launch_poisson_pmf(d_a, d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
