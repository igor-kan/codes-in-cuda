#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_conv1d_edge_detect_d66 {
constexpr int WARP_SIZE = 32;
struct Conv1dCfg {
    int radius;
    int taps;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_conv1d_edge_detect_d66
