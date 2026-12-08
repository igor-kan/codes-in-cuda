#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_kmeans_nearest_centroid_d66 {
constexpr int WARP_SIZE = 32;
struct AssignCfg {
    int centroids;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_kmeans_nearest_centroid_d66
