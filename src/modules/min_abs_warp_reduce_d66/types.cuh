#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_min_abs_warp_reduce_d66 {
constexpr int WARP_SIZE = 32;
struct MinAbsCfg {
    int elements;
    int warps;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_min_abs_warp_reduce_d66
