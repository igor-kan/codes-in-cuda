# Horner Nested Cubic Polynomial Evaluation Kernel (`horner_polynomial_d67`)

> Category: **GPU Numerical Kernels** | Language: **CUDA C++**

## Overview

Evaluates a fixed cubic polynomial at every input using Horner's nested multiply-add form, issuing three fused multiply-add steps per element with no powers or factorials.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P * D) nested multiply-add evaluation for degree D = 3` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- The Horner recurrence is numerically equivalent to the expanded cubic and uses only degree multiply-adds.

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
