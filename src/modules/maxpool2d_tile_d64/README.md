# 2x2 Max Pooling Downsampling Kernel (`maxpool2d_tile_d64`)

> Category: **GPU Image Analytics** | Language: **CUDA C++**

## Overview

Computes the maximum of each non-overlapping 2x2 spatial tile of a fixed-width row-major feature map and writes the pooled value to the halved output resolution.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) four-sample compare per pooled output` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Each pooled output equals the maximum of its 2x2 source tile and never exceeds the global input maximum.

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
