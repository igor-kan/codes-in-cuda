# COO Coordinate-Format Atomic Scatter-Add Aggregation Kernel (`coo_scatter_add_d63`)

> Category: **GPU Sparse Graph Kernels** | Language: **CUDA C++**

## Overview

Consumes a coordinate-format value stream, hashes each linear coordinate into a fixed bucket range, and atomically accumulates its contribution into the destination vector for order-independent reduction.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(NNZ / P) one hashed bucket atomicAdd per coordinate entry` |
| **Space Complexity** | `O(Buckets) accumulator registers in global memory` |

## Mathematical & Safety Invariants

- The final accumulator sum equals the input value sum regardless of thread scheduling order.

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
