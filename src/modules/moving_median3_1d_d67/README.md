# Three-Point One-Dimensional Moving Median Filter Kernel (`moving_median3_1d_d67`)

> Category: **GPU Signal Analytics** | Language: **CUDA C++**

## Overview

Replaces each signal sample with the median of itself and its two clamped neighbours using a branch-free min-max clamp, rejecting isolated impulse spikes while preserving step edges.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(3 * N / P) clamped three-tap median selection per sample` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- A constant signal is reproduced exactly and an isolated spike is replaced by its local median.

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
