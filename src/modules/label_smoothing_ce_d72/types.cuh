#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_label_smoothing_ce_d72 {
constexpr int WARP_SIZE = 32;
struct LabelSmoothCfg {
    float epsilon;
    float classes;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_label_smoothing_ce_d72
