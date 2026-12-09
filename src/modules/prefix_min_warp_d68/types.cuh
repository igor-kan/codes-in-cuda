#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_prefix_min_warp_d68 {
constexpr int WARP_SIZE = 32;
struct PrefixMinCfg {
    int length;
    float identity;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_prefix_min_warp_d68
