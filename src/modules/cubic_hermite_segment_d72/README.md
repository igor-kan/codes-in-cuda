# Batched Cubic Hermite Spline Segment Kernel (`cubic_hermite_segment_d72`)

> Category: **Geometry & Robotics Kernels** | Language: **CUDA C++**

## Overview

Evaluates a Cubic Hermite polynomial h00*p0 + h10*m0 + h01*p1 + h11*m1 for each packed segment of endpoint values, endpoint tangents, and a clamped interpolation parameter.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(S / P) four basis polynomials and four weights per segment` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- At parameter zero the output equals the first endpoint value.
- At parameter one the output equals the second endpoint value.
- Interpolation parameters are clamped to the closed unit interval.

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
