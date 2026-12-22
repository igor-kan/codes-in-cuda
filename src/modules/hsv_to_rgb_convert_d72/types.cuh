#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_hsv_to_rgb_convert_d72 {
constexpr int WARP_SIZE = 32;
struct HsvCfg {
    int pixels;
    float hue_wrap;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_hsv_to_rgb_convert_d72
