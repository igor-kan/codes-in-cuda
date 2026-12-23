#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_signed_triangle_area_d73 {
constexpr int WARP_SIZE = 32;
struct TriAreaCfg {
    int triangles;
    float half;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_signed_triangle_area_d73
