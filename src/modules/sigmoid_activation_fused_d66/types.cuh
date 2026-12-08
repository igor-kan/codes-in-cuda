#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_sigmoid_activation_fused_d66 {
constexpr int WARP_SIZE = 32;
struct SigmoidCfg {
    int count;
    float clamping;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_sigmoid_activation_fused_d66
