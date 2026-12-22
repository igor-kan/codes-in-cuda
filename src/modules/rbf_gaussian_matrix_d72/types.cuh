#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_rbf_gaussian_matrix_d72 {
constexpr int WARP_SIZE = 32;
struct RbfCfg {
    float gamma;
    int rows;
    int cols;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_rbf_gaussian_matrix_d72
