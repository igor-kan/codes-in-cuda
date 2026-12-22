#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_l2_normalize_rows_d72 {
constexpr int WARP_SIZE = 32;
struct RowNormCfg {
    int rows;
    int cols;
    float eps;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_l2_normalize_rows_d72
