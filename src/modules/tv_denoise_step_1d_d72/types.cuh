#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_tv_denoise_step_1d_d72 {
constexpr int WARP_SIZE = 32;
struct TvDenoiseCfg {
    float lambda;
    float eps;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_tv_denoise_step_1d_d72
