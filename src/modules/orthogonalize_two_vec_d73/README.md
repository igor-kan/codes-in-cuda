# Batched Two-Vector Modified Gram-Schmidt Orthogonalization Kernel (`orthogonalize_two_vec_d73`)

> Category: **Linear Algebra Kernels** | Language: **CUDA C++**

## Overview

Orthogonalizes each packed pair of vectors by projecting the second vector onto the first, subtracting that projection, and normalizing both with guarded reciprocal norms.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) dot projection and residual subtraction per vector pair` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- The normalized first vector has unit Euclidean norm unless its input is zero.
- The residual vector is orthogonal to the first vector up to floating-point tolerance.
- Zero vectors map to zero outputs instead of NaN values.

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
