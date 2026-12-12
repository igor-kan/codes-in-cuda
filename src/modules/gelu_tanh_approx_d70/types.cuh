#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_gelu_tanh_approx_d70 {
constexpr int WARP_SIZE = 32;
struct GeluCfg {
    float scale;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_gelu_tanh_approx_d70
