#include "interface.cuh"
#include <cmath>

namespace cu_monte_carlo_pi_lcg_d61 {

__global__ void monte_carlo_pi_kernel(const float* __restrict__ seed, float* __restrict__ out, int n, int samples) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    unsigned int state = static_cast<unsigned int>(seed[i] * 16777216.0f) ^ (i * 2654435761u + 0x9e3779b9u);
    unsigned int inside = 0u;
    for (int s = 0; s < samples; ++s) {
        state = state * 1664525u + 1013904223u;
        float x = static_cast<float>(state & 0xffffu) / 65535.0f;
        state = state * 1664525u + 1013904223u;
        float y = static_cast<float>(state & 0xffffu) / 65535.0f;
        if (x * x + y * y <= 1.0f) inside += 1u;
    }
    out[i] = 4.0f * static_cast<float>(inside) / static_cast<float>(samples);
}
void launch_monte_carlo_pi(const float* d_seed, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    monte_carlo_pi_kernel<<<blocks, 256>>>(d_seed, d_out, n, 4096);
}

} // namespace cu_monte_carlo_pi_lcg_d61
