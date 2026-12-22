# 1D Total Variation Denoising Diffusion Step Kernel (`tv_denoise_step_1d_d72`)

> Category: **Image & Signal Processing** | Language: **CUDA C++**

## Overview

Performs one explicit ROF total-variation denoising update by evaluating the regularized gradient magnitude at each sample and adding the scaled divergence to the signal.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) five-point clamped gradient and divergence update per sample` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Constant signals remain fixed because both finite differences vanish.
- Boundary samples use clamped edge replication.
- The update magnitude is bounded by the explicit step size.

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
