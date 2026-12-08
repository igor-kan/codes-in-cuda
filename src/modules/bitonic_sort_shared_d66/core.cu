#include "interface.cuh"
#include <cmath>

namespace cu_bitonic_sort_shared_d66 {

constexpr int kSortN = 16;

__device__ __forceinline__ void bitonic_compare(float* s, int i, int j, bool ascending) {
    if ((s[i] > s[j]) == ascending) {
        float tmp = s[i];
        s[i] = s[j];
        s[j] = tmp;
    }
}

__global__ void bitonic_sort_kernel(const float* __restrict__ in,
                                    float* __restrict__ out,
                                    int groups) {
    __shared__ float s[kSortN];
    int g = blockIdx.x;
    int t = threadIdx.x;
    if (t < kSortN && g < groups) {
        s[t] = in[g * kSortN + t];
    }
    __syncthreads();
    for (int size = 2; size <= kSortN; size <<= 1) {
        for (int stride = size >> 1; stride > 0; stride >>= 1) {
            if (t < kSortN) {
                int partner = t ^ stride;
                if (partner > t) {
                    bool ascending = ((t & size) == 0);
                    bitonic_compare(s, t, partner, ascending);
                }
            }
            __syncthreads();
        }
    }
    if (t < kSortN && g < groups) {
        out[g * kSortN + t] = s[t];
    }
}

void launch_bitonic_sort(const float* d_in, float* d_out, int n) {
    int groups = n / kSortN;
    if (groups < 1) groups = 1;
    bitonic_sort_kernel<<<groups, kSortN>>>(d_in, d_out, groups);
}

} // namespace cu_bitonic_sort_shared_d66
