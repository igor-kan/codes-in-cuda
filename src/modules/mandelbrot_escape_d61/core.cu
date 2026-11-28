#include "interface.cuh"
#include <cmath>

namespace cu_mandelbrot_escape_d61 {

__global__ void mandelbrot_kernel(const float* __restrict__ in, float* __restrict__ out, int n, int max_iter) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    int grid = static_cast<int>(sqrtf(static_cast<float>(n))) + 1;
    int gx = i % grid;
    int gy = i / grid;
    float cx = -2.0f + 3.0f * static_cast<float>(gx) / static_cast<float>(grid);
    float cy = -1.0f + 2.0f * static_cast<float>(gy) / static_cast<float>(grid);
    float zx = in[i];
    float zy = 0.0f;
    int iter = 0;
    while (iter < max_iter && zx * zx + zy * zy <= 4.0f) {
        float nx = zx * zx - zy * zy + cx;
        zy = 2.0f * zx * zy + cy;
        zx = nx;
        ++iter;
    }
    out[i] = static_cast<float>(iter) / static_cast<float>(max_iter);
}
void launch_mandelbrot(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    mandelbrot_kernel<<<blocks, 256>>>(d_in, d_out, n, 128);
}

} // namespace cu_mandelbrot_escape_d61
