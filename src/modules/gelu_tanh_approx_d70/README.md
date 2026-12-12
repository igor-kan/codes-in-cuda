# Hyperbolic-Tangent Approximate GELU Activation Kernel (`gelu_tanh_approx_d70`)

> Category: **Deep Learning Kernels** | Language: **CUDA C++**

## Overview

Evaluates the tanh approximation of the Gaussian error linear unit 0.5 * x * (1 + tanh(sqrt(2/pi) * (x + 0.044715 * x^3))) for every element in parallel.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one cubic polynomial, one tanh, and one multiply per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- The origin maps exactly to zero.
- The output sign matches the input sign.
- Large positive inputs approach the input value from below.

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
