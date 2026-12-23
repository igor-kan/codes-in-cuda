#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_orthogonalize_two_vec_d73 {
constexpr int WARP_SIZE = 32;
struct GramSchmidtCfg {
    int pairs;
    float eps;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_orthogonalize_two_vec_d73
