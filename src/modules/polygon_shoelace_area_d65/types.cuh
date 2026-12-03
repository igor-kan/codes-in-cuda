#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_polygon_shoelace_area_d65 {
constexpr int WARP_SIZE = 32;
struct ShoelaceCfg {
    int quads;
    int verts_per_quad;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_polygon_shoelace_area_d65
