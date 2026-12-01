#include "interface.cuh"
#include <cmath>

namespace cu_bbox_iou_adjacent_d64 {

constexpr int kBoxDims = 4;

__device__ __forceinline__ float iou_pair(const float* a, const float* b) {
    float ix1 = fmaxf(a[0], b[0]);
    float iy1 = fmaxf(a[1], b[1]);
    float ix2 = fminf(a[2], b[2]);
    float iy2 = fminf(a[3], b[3]);
    float iw = fmaxf(0.0f, ix2 - ix1);
    float ih = fmaxf(0.0f, iy2 - iy1);
    float inter = iw * ih;
    float area_a = fmaxf(0.0f, a[2] - a[0]) * fmaxf(0.0f, a[3] - a[1]);
    float area_b = fmaxf(0.0f, b[2] - b[0]) * fmaxf(0.0f, b[3] - b[1]);
    float uni = area_a + area_b - inter;
    return uni > 0.0f ? inter / uni : 0.0f;
}

__global__ void bbox_iou_kernel(const float* __restrict__ in, float* __restrict__ out, int n) {
    int boxes = n / kBoxDims;
    int pairs = boxes - 1;
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= pairs) return;
    out[i] = iou_pair(&in[i * kBoxDims], &in[(i + 1) * kBoxDims]);
}

void launch_bbox_iou(const float* d_in, float* d_out, int n) {
    int pairs = n / kBoxDims - 1;
    if (pairs < 0) pairs = 0;
    int blocks = (pairs + 255) / 256;
    if (blocks < 1) blocks = 1;
    bbox_iou_kernel<<<blocks, 256>>>(d_in, d_out, n);
}

} // namespace cu_bbox_iou_adjacent_d64
