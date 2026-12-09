#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_reverse_swap_d68 {
constexpr int WARP_SIZE = 32;
struct ReverseCfg {
    int length;
    int elements;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_reverse_swap_d68
