#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_focal_loss_binary_d71 {
constexpr int WARP_SIZE = 32;
struct FocalCfg {
    float alpha;
    float gamma;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_focal_loss_binary_d71
