# 3x3 Median Filter Order-Statistic Kernel (`median_filter_3x3_d64`)

> Category: **GPU Image Analytics** | Language: **CUDA C++**

## Overview

Loads the 3x3 neighbourhood of every interior pixel into registers, sorts the nine samples with an in-register insertion sort, and emits the median while copying the border unchanged.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) nine-sample insertion sort per interior pixel` |
| **Space Complexity** | `O(9) registers per thread` |

## Mathematical & Safety Invariants

- Every filtered output is one of the nine source samples and a constant neighbourhood is reproduced exactly.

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
