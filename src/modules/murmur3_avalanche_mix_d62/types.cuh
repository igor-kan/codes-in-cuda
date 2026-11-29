#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_murmur3_avalanche_mix_d62 {
constexpr int WARP_SIZE = 32;
struct MurmurCfg {
    unsigned int seed;
    int keys;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_murmur3_avalanche_mix_d62
