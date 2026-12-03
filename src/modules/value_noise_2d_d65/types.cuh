#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_value_noise_2d_d65 {
constexpr int WARP_SIZE = 32;
struct ValueNoiseCfg {
    int width;
    int height;
    float frequency;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_value_noise_2d_d65
