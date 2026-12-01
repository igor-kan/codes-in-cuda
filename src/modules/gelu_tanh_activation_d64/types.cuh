#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_gelu_tanh_activation_d64 {
constexpr int WARP_SIZE = 32;
struct GeluCfg {
    float scale;
    float cubic;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_gelu_tanh_activation_d64
