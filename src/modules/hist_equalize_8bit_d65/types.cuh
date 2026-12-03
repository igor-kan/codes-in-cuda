#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_hist_equalize_8bit_d65 {
constexpr int WARP_SIZE = 32;
struct HistEqCfg {
    int bins;
    int elements;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_hist_equalize_8bit_d65
