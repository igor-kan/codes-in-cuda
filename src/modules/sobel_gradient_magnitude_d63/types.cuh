#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_sobel_gradient_magnitude_d63 {
constexpr int WARP_SIZE = 32;
struct SobelCfg {
    int width;
    int height;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_sobel_gradient_magnitude_d63
