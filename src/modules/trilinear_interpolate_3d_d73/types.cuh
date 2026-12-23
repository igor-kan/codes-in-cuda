#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_trilinear_interpolate_3d_d73 {
constexpr int WARP_SIZE = 32;
struct TriInterpCfg {
    int samples;
    float min_frac;
    float max_frac;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_trilinear_interpolate_3d_d73
