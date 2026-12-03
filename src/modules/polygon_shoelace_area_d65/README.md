# Quadrilateral Shoelace Signed-Area Parallel Kernel (`polygon_shoelace_area_d65`)

> Category: **GPU Geometry Analytics** | Language: **CUDA C++**

## Overview

Treats every four consecutive vertices as a closed quadrilateral, accumulates the shoelace cross-product terms, and writes the absolute enclosed area scaled by one half.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V / P) four cross-product terms per quad with one thread per quad` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every emitted area is non-negative and is invariant under cyclic vertex rotation.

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
