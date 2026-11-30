#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_bitonic_block_sort_d63 {
constexpr int WARP_SIZE = 32;
struct BitonicCfg {
    int block_size;
    bool ascending;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_bitonic_block_sort_d63
