#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_coo_scatter_add_d63 {
constexpr int WARP_SIZE = 32;
struct CooCfg {
    int nnz;
    int buckets;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_coo_scatter_add_d63
