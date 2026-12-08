#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_l1_norm_block_reduce_d67 {
constexpr int WARP_SIZE = 32;
struct L1Cfg {
    int elements;
    int threads;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_l1_norm_block_reduce_d67
