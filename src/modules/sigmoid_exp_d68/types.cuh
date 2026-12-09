#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_sigmoid_exp_d68 {
constexpr int WARP_SIZE = 32;
struct SigmoidCfg {
    float scale;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_sigmoid_exp_d68
