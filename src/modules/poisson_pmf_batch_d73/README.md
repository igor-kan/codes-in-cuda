# Batched Poisson Probability Mass Function Kernel (`poisson_pmf_batch_d73`)

> Category: **Probability & Statistics Kernels** | Language: **CUDA C++**

## Overview

Evaluates Poisson probability mass exp(k * log(lambda) - lambda - lgamma(k + 1)) for packed event counts and rate parameters while guarding invalid inputs.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one exponential and one log-gamma evaluation per sample` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every valid probability mass lies in the closed zero-to-one interval.
- Negative event counts are clamped to zero before exponentiation.
- Rates at or below zero emit zero probability instead of NaN.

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
