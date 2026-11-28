#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_hamming_xor_popc_d61 {
constexpr int WARP_SIZE = 32;
struct HammingCfg {
    int words;
    int bits;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_hamming_xor_popc_d61
