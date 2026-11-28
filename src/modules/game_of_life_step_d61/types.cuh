#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_game_of_life_step_d61 {
constexpr int WARP_SIZE = 32;
struct LifeCfg {
    int width;
    int height;
    int generations;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_game_of_life_step_d61
