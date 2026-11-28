# Packed Two-Dimensional Squared L2 Distance Kernel (`knn_l2_sq_dist_d61`)

> Category: **GPU Similarity Search** | Language: **CUDA C++**

## Overview

Decomposes a packed (x, y) point buffer and computes each point's squared Euclidean distance to a fixed query location, the core distance primitive of k-nearest-neighbor search.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) two-component difference and square accumulation per point` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every squared distance is non-negative and identical points yield exactly zero distance.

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
