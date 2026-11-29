#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_gray_code_decode_d62 {
constexpr int WARP_SIZE = 32;
struct GrayDecodeCfg {
    int words;
    int bits;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_gray_code_decode_d62
