# Batched Monotone Cubic Root Bisection Kernel (`bisection_root_batch_d71`)

> Category: **Numerical Solvers** | Language: **CUDA C++**

## Overview

Locates the real root of the cubic x^3 - x - 1 inside independent per-thread sign-change brackets by fixed-count bisection with monotone sign updates.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * K / P) twenty-four fixed bisection iterations per bracketed root` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- The retained bracket endpoints always straddle a sign change.
- The final root lies within the initial interval.
- Each iteration halves the bracket width.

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
