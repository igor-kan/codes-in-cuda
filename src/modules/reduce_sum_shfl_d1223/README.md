# Two-Stage Warp-Shuffle Block Sum Reduction Kernel (`reduce_sum_shfl_d1223`)

> Category: **GPU Reductions & Atomics** | Language: **CUDA C++**

## Overview

Reduces 256 floats per CTA using register warp shuffles and minimal shared memory for cross-warp aggregation.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log W) warp shfl_down + single warp block flush` |
| **Space Complexity** | `O(8) shared warp partials` |

## Mathematical & Safety Invariants

- Thread 0 writes the exact sum of all active CTA inputs.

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
