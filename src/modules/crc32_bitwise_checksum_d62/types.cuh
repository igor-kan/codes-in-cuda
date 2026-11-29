#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_crc32_bitwise_checksum_d62 {
constexpr int WARP_SIZE = 32;
struct Crc32Cfg {
    unsigned int polynomial;
    unsigned int seed;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_crc32_bitwise_checksum_d62
