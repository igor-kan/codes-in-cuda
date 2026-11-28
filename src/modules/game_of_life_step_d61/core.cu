#include "interface.cuh"
#include <cmath>

namespace cu_game_of_life_step_d61 {

__device__ __forceinline__ int life_neighbors(const float* in, int x, int y, int w, int h) {
    int cnt = 0;
    for (int dy = -1; dy <= 1; ++dy) {
        for (int dx = -1; dx <= 1; ++dx) {
            if (dx == 0 && dy == 0) continue;
            int nx = (x + dx + w) % w;
            int ny = (y + dy + h) % h;
            cnt += in[ny * w + nx] > 0.5f ? 1 : 0;
        }
    }
    return cnt;
}
__global__ void game_of_life_kernel(const float* __restrict__ in, float* __restrict__ out, int n, int w) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= n) return;
    int h = n / w;
    int x = i % w;
    int y = i / w;
    int nb = life_neighbors(in, x, y, w, h);
    bool alive = in[i] > 0.5f;
    bool next = (alive && (nb == 2 || nb == 3)) || (!alive && nb == 3);
    out[i] = next ? 1.0f : 0.0f;
}
void launch_game_of_life(const float* d_in, float* d_out, int n) {
    int blocks = (n + 255) / 256;
    game_of_life_kernel<<<blocks, 256>>>(d_in, d_out, n, 16);
}

} // namespace cu_game_of_life_step_d61
