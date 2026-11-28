#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_smoothstep_hermite_d61 {
constexpr int WARP_SIZE = 32;
struct SmoothstepCfg {
    int count;
    float edge0;
    float edge1;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_smoothstep_hermite_d61
