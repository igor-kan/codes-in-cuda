# Exponential Linear Unit Activation Kernel (`elu_activation_d69`)

> Category: **Deep Learning Kernels** | Language: **CUDA C++**

## Overview

Applies the exponential linear unit, returning each positive input unchanged and mapping negative inputs through alpha times expm1 so activations approach negative alpha smoothly.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one expm1 per negative element and identity per positive element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Positive inputs are returned unchanged.
- Negative activations lie strictly between negative alpha and zero.
- The function is continuous and monotone at the origin.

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
