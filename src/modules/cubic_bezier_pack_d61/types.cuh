#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_cubic_bezier_pack_d61 {
constexpr int WARP_SIZE = 32;
struct BezierSpan {
    int curves;
    int stride;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_cubic_bezier_pack_d61
