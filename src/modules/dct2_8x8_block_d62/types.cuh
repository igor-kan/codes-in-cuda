#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_dct2_8x8_block_d62 {
constexpr int WARP_SIZE = 32;
struct Dct2Cfg {
    int block_size;
    int block_count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_dct2_8x8_block_d62
