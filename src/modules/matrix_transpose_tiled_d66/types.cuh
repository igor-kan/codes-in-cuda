#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_matrix_transpose_tiled_d66 {
constexpr int WARP_SIZE = 32;
struct TransposeCfg {
    int tile_rows;
    int tile_cols;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_matrix_transpose_tiled_d66
