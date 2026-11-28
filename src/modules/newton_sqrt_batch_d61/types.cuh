#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_newton_sqrt_batch_d61 {
constexpr int WARP_SIZE = 32;
struct NewtonSqrtCfg {
    int iterations;
    float tolerance;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_newton_sqrt_batch_d61
