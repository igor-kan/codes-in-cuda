#pragma once
#include "types.cuh"
#include "errors.cuh"

namespace cu_game_of_life_step_d61 {
void launch_game_of_life(const float* d_in, float* d_out, int n);

KernelStatus validate_grid_dim(int n);
} // namespace cu_game_of_life_step_d61
