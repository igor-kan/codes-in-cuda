# Root-Mean-Square Layer Normalization Per-Row Kernel (`rmsnorm_row_kernel_d63`)

> Category: **GPU Deep Learning** | Language: **CUDA C++**

## Overview

Accumulates the mean of squared activations across each fixed-width row, takes its reciprocal square root with an epsilon floor, and rescales the row in place-equivalent output bandwidth.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) one row-local sum of squares plus one rescale sweep` |
| **Space Complexity** | `O(RowWidth) registers per active row-thread` |

## Mathematical & Safety Invariants

- For an all-zero row the scale equals rsqrt(epsilon) and the normalized output remains exactly zero.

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
