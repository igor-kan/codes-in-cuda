#include "interface.cuh"
#include <cmath>

namespace cu_poisson_pmf_batch_d73 {

__device__ __forceinline__ float poisson_pmf(float kf, float lambda) {
    if (lambda <= 0.0f) return 0.0f;
    float k = fmaxf(kf, 0.0f);
    if (k != floorf(k)) return 0.0f;
    float logp = k * logf(lambda) - lambda - lgammaf(k + 1.0f);
    return expf(logp);
}

__global__ void poisson_pmf_kernel(const float* __restrict__ kvals,
                                   const float* __restrict__ lambdas,
                                   float* __restrict__ out,
                                   int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    out[i] = poisson_pmf(kvals[i], lambdas[i]);
}

void launch_poisson_pmf(const float* d_k, const float* d_lambda,
                        float* d_out, int n) {
    int blocks = (n + 255) / 256;
    if (blocks < 1) blocks = 1;
    poisson_pmf_kernel<<<blocks, 256>>>(d_k, d_lambda, d_out, n);
}

} // namespace cu_poisson_pmf_batch_d73
