#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_knn_l2_sq_dist_d61 {
constexpr int WARP_SIZE = 32;
struct KnnCfg {
    float query_x;
    float query_y;
    int dims;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_knn_l2_sq_dist_d61
