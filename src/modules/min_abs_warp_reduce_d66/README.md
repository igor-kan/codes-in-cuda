# Two-Level Warp-Shuffle Minimum Absolute Value Reduction (`min_abs_warp_reduce_d66`)

> Category: **GPU Reduction Primitives** | Language: **CUDA C++**

## Overview

Reduces the minimum absolute value across each 256-thread block using five intra-warp shuffle steps, a shared warp-partial table, and a final cross-warp shuffle reduction.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P + log W) hierarchical shuffle reduction over W warps` |
| **Space Complexity** | `O(WarpCount) shared partials per block` |

## Mathematical & Safety Invariants

- Each block output is a non-negative absolute magnitude no larger than every element in its block.

## Module Architecture

| File | Lifecycle Role |
| :--- | :--- |
| `types.cuh` | Stage 01 |
| `errors.cuh` | Stage 02 |
| `interface.cuh` | Stage 03 |
| `core.cu` | Stage 04 |
| `validation.cu` | Stage 05 |
| `fast_path.cu` | Stage 06 |
| `concurrent.cu` | Stage 07 |
| `invariants.cu` | Stage 08 |
| `unit_tests.cu` | Stage 09 |
| `property_tests.cu` | Stage 10 |
| `benchmark.cu` | Stage 11 |
| `README.md` | Stage 12 |

## Verification & Execution Example

```text
nvcc -std=c++17 -O3 -arch=sm_80 core.cu validation.cu fast_path.cu concurrent.cu invariants.cu unit_tests.cu -o test_cu && ./test_cu
```

---
© 2026 Igor Kan
