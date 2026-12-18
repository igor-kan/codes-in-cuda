#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_unsharp_mask_1d_d71 {
constexpr int WARP_SIZE = 32;
struct UnsharpCfg {
    float amount;
    int radius;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_unsharp_mask_1d_d71
