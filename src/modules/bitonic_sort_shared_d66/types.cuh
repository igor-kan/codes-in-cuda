#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_bitonic_sort_shared_d66 {
constexpr int WARP_SIZE = 32;
struct BitonicCfg {
    int group_size;
    int groups;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_bitonic_sort_shared_d66
