#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_relu6_bounded_d70 {
constexpr int WARP_SIZE = 32;
struct Relu6Cfg {
    float six;
    int count;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_relu6_bounded_d70
