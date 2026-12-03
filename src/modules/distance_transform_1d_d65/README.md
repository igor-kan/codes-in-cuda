# Brute-Force 1D Squared Euclidean Distance Transform Kernel (`distance_transform_1d_d65`)

> Category: **GPU Image Analytics** | Language: **CUDA C++**

## Overview

Assigns one thread to each image row and, for every column, scans all columns of that row to find the nearest zero sample and writes the squared horizontal distance to the closest one.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(W^2 / P) nearest-zero search per row with one thread per row` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Zero samples map to exactly zero distance and every non-zero output is a positive squared offset to a zero sample.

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
