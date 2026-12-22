# Gaussian Radial Basis Function Matrix Kernel (`rbf_gaussian_matrix_d72`)

> Category: **Machine Learning Kernels** | Language: **CUDA C++**

## Overview

Evaluates the dense Gaussian radial basis kernel matrix K[r, c] = exp(-gamma * (x[r] - y[c])^2) over all pairs of one-dimensional point coordinates in a single coalesced pass.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(R * C / P) one squared difference and one exponential per matrix entry` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every kernel entry lies in the open-closed interval zero to one.
- Coincident coordinates evaluate to exactly one.
- The matrix is symmetric when both coordinate arrays match.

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
