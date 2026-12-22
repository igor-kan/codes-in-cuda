#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_cubic_hermite_segment_d72 {
constexpr int WARP_SIZE = 32;
struct HermiteCfg {
    int segments;
    float min_t;
    float max_t;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_cubic_hermite_segment_d72
