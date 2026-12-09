# Logistic Sigmoid Exponential Activation Kernel (`sigmoid_exp_d68`)

> Category: **Deep Learning Kernels** | Language: **CUDA C++**

## Overview

Applies the logistic sigmoid 1 / (1 + exp(-x)) to every element with a single negated exponential and reciprocal, mapping the real line monotonically into the open unit interval.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one negated exponential and one reciprocal per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every activation lies strictly between zero and one.
- The function is exactly one half at the origin and strictly increasing.
- Large positive inputs saturate toward one without overflow.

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
