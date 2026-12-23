#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_poisson_pmf_batch_d73 {
constexpr int WARP_SIZE = 32;
struct PoissonCfg {
    float min_lambda;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_poisson_pmf_batch_d73
