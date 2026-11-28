#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_monte_carlo_pi_lcg_d61 {
constexpr int WARP_SIZE = 32;
struct MonteCarloCfg {
    int samples;
    unsigned int seed;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_monte_carlo_pi_lcg_d61
