# Batched Signed Triangle Area Cross-Product Kernel (`signed_triangle_area_d73`)

> Category: **Computational Geometry Kernels** | Language: **CUDA C++**

## Overview

Computes the signed area of each packed 2D triangle from three vertex coordinates using the shoelace cross product and a half scaling factor.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(T / P) one 2D cross product and half scaling per triangle` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Counter-clockwise vertex order yields positive area and clockwise order yields negative area.
- Collinear triangles evaluate to zero area.
- Swapping two vertices negates the signed area.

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
