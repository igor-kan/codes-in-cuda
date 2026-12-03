#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_gaussian_blur_separable_d65 {
constexpr int WARP_SIZE = 32;
struct GaussCfg {
    int width;
    int height;
    int radius;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_gaussian_blur_separable_d65
