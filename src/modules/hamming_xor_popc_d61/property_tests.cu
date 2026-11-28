#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_hamming_xor_popc_d61::validate_grid_dim(0) == cu_hamming_xor_popc_d61::KernelStatus::InvalidDimension);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 512 * sizeof(float));
    cudaMalloc(&d_b, 512 * sizeof(float));
    cu_hamming_xor_popc_d61::launch_hamming_xor(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
