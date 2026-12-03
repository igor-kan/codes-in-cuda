#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_distance_transform_1d_d65 {
constexpr int WARP_SIZE = 32;
struct DtCfg {
    int width;
    int rows;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_distance_transform_1d_d65
