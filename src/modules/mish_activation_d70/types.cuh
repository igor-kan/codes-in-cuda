#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_mish_activation_d70 {
constexpr int WARP_SIZE = 32;
struct MishCfg {
    float threshold;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_mish_activation_d70
