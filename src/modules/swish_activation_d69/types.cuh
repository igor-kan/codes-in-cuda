#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_swish_activation_d69 {
constexpr int WARP_SIZE = 32;
struct SwishCfg {
    float beta;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_swish_activation_d69
