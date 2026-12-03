#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_integral_image_sat_d65 {
constexpr int WARP_SIZE = 32;
struct SatCfg {
    int width;
    int height;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_integral_image_sat_d65
