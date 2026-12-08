#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_moving_median3_1d_d67 {
constexpr int WARP_SIZE = 32;
struct Median3Cfg {
    int radius;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_moving_median3_1d_d67
