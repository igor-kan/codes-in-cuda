#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_pairwise_l1_matrix_d73 {
constexpr int WARP_SIZE = 32;
struct L1MatrixCfg {
    int rows;
    int cols;
    float scale;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_pairwise_l1_matrix_d73
