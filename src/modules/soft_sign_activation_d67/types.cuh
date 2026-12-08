#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_soft_sign_activation_d67 {
constexpr int WARP_SIZE = 32;
struct SoftSignCfg {
    float epsilon;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_soft_sign_activation_d67
