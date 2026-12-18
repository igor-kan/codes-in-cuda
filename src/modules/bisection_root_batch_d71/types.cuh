#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_bisection_root_batch_d71 {
constexpr int WARP_SIZE = 32;
struct BisectCfg {
    int iterations;
    float tol;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_bisection_root_batch_d71
