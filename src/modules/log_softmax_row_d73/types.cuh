#pragma once
#include <cuda_runtime.h>
#include <cstdint>
#include <cstddef>

namespace cu_log_softmax_row_d73 {
constexpr int WARP_SIZE = 32;
struct LogSoftmaxCfg {
    int rows;
    int cols;
    float beta;
};

struct LaunchMetrics {
    int blocks = 1;
    int threads = 256;
};
} // namespace cu_log_softmax_row_d73
