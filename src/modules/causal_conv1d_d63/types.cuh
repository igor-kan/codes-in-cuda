#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_causal_conv1d_d63 {
constexpr int WARP_SIZE = 32;
struct CausalConvCfg {
    int taps;
    int length;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_causal_conv1d_d63
