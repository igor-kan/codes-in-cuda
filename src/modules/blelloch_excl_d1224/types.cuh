#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_blelloch_excl_d1224 {
constexpr int WARP_SIZE = 32;
enum class KernelStatus {
    Ok = 0,
    InvalidDimension = 1,
    LaunchError = 2
};
struct BlellochCfg {
    int n_threads;
    int exclusive;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_blelloch_excl_d1224
