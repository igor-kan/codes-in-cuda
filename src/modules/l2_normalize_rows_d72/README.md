# Row-Wise L2 Normalization Shared Reduction Kernel (`l2_normalize_rows_d72`)

> Category: **Parallel Primitives** | Language: **CUDA C++**

## Overview

Normalizes every row of a row-major matrix to unit L2 norm by reducing squared entries through a tree in shared memory and rescaling with a guarded reciprocal square root.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(R * C / P) one shared-memory block reduction per matrix row` |
| **Space Complexity** | `O(BlockDim) shared memory per row block` |

## Mathematical & Safety Invariants

- Every non-zero output row has squared L2 norm equal to one.
- Zero rows are mapped to all zeros instead of NaN.
- Row reduction uses a power-of-two shared tree with synchronization barriers.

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
