# Packed Cubic Bezier Bernstein Basis Evaluation Kernel (`cubic_bezier_pack_d61`)

> Category: **GPU Geometry Kernels** | Language: **CUDA C++**

## Overview

Evaluates cubic Bezier segments stored as (t, p0, p1, p2, p3) quintuples using the Bernstein weights (1-t)^3, 3(1-t)^2 t, 3(1-t)t^2, t^3.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(C / P) four-term Bernstein polynomial blend per packed curve` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Blended outputs stay within the convex hull of the four control values.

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
