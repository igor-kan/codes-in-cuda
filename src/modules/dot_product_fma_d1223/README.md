# Warp-Reduced Fused Multiply-Add Vector Dot Product Kernel (`dot_product_fma_d1223`)

> Category: **GPU BLAS Primitives** | Language: **CUDA C++**

## Overview

Computes inner product <a, b> using single-rounding fmaf() followed by warp butterfly reduction and atomic block flush.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / B + log W) coalesced fmaf accumulation + warp reduce` |
| **Space Complexity** | `O(8) warp partials` |

## Mathematical & Safety Invariants

- Accumulated scalar equals sum_i a[i] * b[i] up to FP32 associativity.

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
