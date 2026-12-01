#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_median_filter_3x3_d64 {
constexpr int WARP_SIZE = 32;
struct MedianCfg {
    int width;
    int height;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_median_filter_3x3_d64
