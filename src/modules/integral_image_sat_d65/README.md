# Two-Pass Integral Image Summed-Area Table Kernel (`integral_image_sat_d65`)

> Category: **GPU Image Analytics** | Language: **CUDA C++**

## Overview

Computes a summed-area table in two passes: one thread per row accumulates a running horizontal prefix, then one thread per column accumulates the vertical prefix in place over the intermediate image.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) horizontal prefix pass plus O(N / P) vertical prefix pass` |
| **Space Complexity** | `O(N) summed-area table in the output buffer` |

## Mathematical & Safety Invariants

- The bottom-right table entry equals the total image sum and each entry dominates its left and upper neighbours.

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
