#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_harris_corner_response_d64 {
constexpr int WARP_SIZE = 32;
struct HarrisCfg {
    int width;
    int height;
    float kappa;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_harris_corner_response_d64
