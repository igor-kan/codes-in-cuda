#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_mandelbrot_escape_d61 {
constexpr int WARP_SIZE = 32;
struct MandelbrotCfg {
    int width;
    int height;
    int max_iter;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_mandelbrot_escape_d61
