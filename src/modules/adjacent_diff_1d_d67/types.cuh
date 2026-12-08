#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_adjacent_diff_1d_d67 {
constexpr int WARP_SIZE = 32;
struct DiffCfg {
    int elements;
    float scale;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_adjacent_diff_1d_d67
