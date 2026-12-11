#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_leaky_relu_slope_d69 {
constexpr int WARP_SIZE = 32;
struct LeakyCfg {
    float slope;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_leaky_relu_slope_d69
