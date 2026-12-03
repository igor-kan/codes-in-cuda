#include "interface.cuh"
#include <cmath>

namespace cu_integral_image_sat_d65 {

constexpr int kSatWidth = 16;

__global__ void sat_rows_kernel(const float* __restrict__ in,
                                float* __restrict__ out,
                                int rows) {
    int r = blockIdx.x * blockDim.x + threadIdx.x;
    if (r >= rows) return;
    int base = r * kSatWidth;
    float acc = 0.0f;
    for (int c = 0; c < kSatWidth; ++c) {
        acc += in[base + c];
        out[base + c] = acc;
    }
}

__global__ void sat_cols_kernel(float* img, int rows) {
    int c = blockIdx.x * blockDim.x + threadIdx.x;
    if (c >= kSatWidth) return;
    float acc = 0.0f;
    for (int r = 0; r < rows; ++r) {
        int idx = r * kSatWidth + c;
        acc += img[idx];
        img[idx] = acc;
    }
}

void launch_integral_image(const float* d_in, float* d_out, int n) {
    int rows = n / kSatWidth;
    int row_blocks = (rows + 255) / 256;
    if (row_blocks < 1) row_blocks = 1;
    sat_rows_kernel<<<row_blocks, 256>>>(d_in, d_out, rows);
    sat_cols_kernel<<<(kSatWidth + 31) / 32, 32>>>(d_out, rows);
}

} // namespace cu_integral_image_sat_d65
