# Self-Gated Swish Activation Kernel (`swish_activation_d69`)

> Category: **Deep Learning Kernels** | Language: **CUDA C++**

## Overview

Evaluates the self-gated swish activation x * sigmoid(x) by forming the logistic gate 1 / (1 + exp(-x)) and multiplying it by the input, yielding a smooth non-monotone below the origin.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one exponential, one reciprocal, and one multiply per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- The origin maps exactly to zero.
- The output sign matches the input sign.
- Large positive inputs approach the input value.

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
