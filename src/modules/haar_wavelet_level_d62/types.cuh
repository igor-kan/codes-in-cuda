#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_haar_wavelet_level_d62 {
constexpr int WARP_SIZE = 32;
struct HaarCfg {
    int samples;
    int levels;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_haar_wavelet_level_d62
