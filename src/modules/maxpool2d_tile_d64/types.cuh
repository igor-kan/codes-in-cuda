#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_maxpool2d_tile_d64 {
constexpr int WARP_SIZE = 32;
struct MaxPoolCfg {
    int width;
    int height;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_maxpool2d_tile_d64
