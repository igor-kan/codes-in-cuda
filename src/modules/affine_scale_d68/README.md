# Fused Affine Scale-and-Bias Transform Kernel (`affine_scale_d68`)

> Category: **GPU Numerical Kernels** | Language: **CUDA C++**

## Overview

Transforms every element by the affine map y = a*x + b with compile-time constants, performing a single fused multiply-add per value for bandwidth-bound normalization passes.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one multiply-add per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- The transform is affine so equal inputs map to equal outputs.
- The map is strictly increasing whenever the slope is positive.
- The origin maps exactly to the bias constant.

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
