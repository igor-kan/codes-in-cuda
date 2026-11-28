#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_mandelbrot_escape_d61 {
void launch_mandelbrot(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_mandelbrot_escape_d61
