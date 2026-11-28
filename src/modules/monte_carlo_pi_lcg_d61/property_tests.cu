#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_monte_carlo_pi_lcg_d61::validate_grid_dim(0) == cu_monte_carlo_pi_lcg_d61::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_monte_carlo_pi_lcg_d61::launch_monte_carlo_pi(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
