# Two-Pass Warp-Reduced Vector L2 Unit Normalization Kernel (`l2_normalize_d1224`)

> Category: **GPU BLAS Primitives** | Language: **CUDA C++**

## Overview

Computes reciprocal L2 norm across each 32-lane warp and rescales entries to unit Euclidean length.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log W) squared-norm butterfly + unit scale` |
| **Space Complexity** | `O(1) warp registers` |

## Mathematical & Safety Invariants

- Every normalized warp subvector satisfies ||u||_2 == 1.0 up to epsilon.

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
