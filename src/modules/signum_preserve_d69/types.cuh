#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_signum_preserve_d69 {
constexpr int WARP_SIZE = 32;
struct SignumCfg {
    int count;
    float epsilon;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_signum_preserve_d69
