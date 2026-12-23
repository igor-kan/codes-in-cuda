# Pairwise Manhattan L1 Distance Matrix Kernel (`pairwise_l1_matrix_d73`)

> Category: **Machine Learning Kernels** | Language: **CUDA C++**

## Overview

Computes the dense pairwise Manhattan distance matrix D[r, c] = abs(x[r] - y[c]) between two one-dimensional coordinate arrays in a single coalesced launch.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(R * C / P) one absolute difference and store per output matrix entry` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every output distance is non-negative.
- Identical coordinate arrays yield a symmetric matrix with zero diagonal.
- Coincident coordinates evaluate to exactly zero.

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
