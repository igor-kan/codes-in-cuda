#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_wrap_angle_pi_d67 {
constexpr int WARP_SIZE = 32;
struct WrapCfg {
    float period;
    float half_period;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_wrap_angle_pi_d67
