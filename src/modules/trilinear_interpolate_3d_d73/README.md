# Batched 3D Trilinear Volume Interpolation Kernel (`trilinear_interpolate_3d_d73`)

> Category: **Geometry & Volume Kernels** | Language: **CUDA C++**

## Overview

Evaluates trilinear interpolation inside each packed axis-aligned unit cube using fractional coordinates and eight corner values blended along x, y, and z axes.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) eight corner gathers and seven linear blends per volume sample` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- All interpolation weights remain non-negative and sum to one.
- Identical corner values reproduce the constant field exactly.
- Fractional coordinates are clamped to the closed unit interval.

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
