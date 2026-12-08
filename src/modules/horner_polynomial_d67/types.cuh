#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_horner_polynomial_d67 {
constexpr int WARP_SIZE = 32;
struct HornerCfg {
    int degree;
    float x_scale;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_horner_polynomial_d67
