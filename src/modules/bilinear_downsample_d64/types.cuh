#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_bilinear_downsample_d64 {
constexpr int WARP_SIZE = 32;
struct ResizeCfg {
    int src_width;
    int dst_width;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_bilinear_downsample_d64
