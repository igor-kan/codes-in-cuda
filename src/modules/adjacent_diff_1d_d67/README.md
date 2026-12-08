# Forward Adjacent Difference Finite-Difference Kernel (`adjacent_diff_1d_d67`)

> Category: **GPU Signal Analytics** | Language: **CUDA C++**

## Overview

Computes the forward finite difference of a signal, subtracting each sample from its successor and emitting a zero for the terminal element so the output length matches the input length.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one subtraction and one zero-tail write per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- A constant signal produces an identically zero difference and the terminal output element is zero.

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
