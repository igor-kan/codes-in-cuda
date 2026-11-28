#include "interface.cuh"
#include <cassert>

int main() {
    assert(cu_mandelbrot_escape_d61::validate_grid_dim(256) == cu_mandelbrot_escape_d61::KernelStatus::Ok);
    float *d_a = nullptr, *d_b = nullptr;
    cudaMalloc(&d_a, 256 * sizeof(float));
    cudaMalloc(&d_b, 256 * sizeof(float));
    cu_mandelbrot_escape_d61::launch_mandelbrot(d_a, d_b, 256);
    cudaFree(d_a);
    cudaFree(d_b);
    return 0;
}
