#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_rmsnorm_row_kernel_d63 {
constexpr int WARP_SIZE = 32;
struct RmsNormCfg {
    int row_width;
    float epsilon;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_rmsnorm_row_kernel_d63
