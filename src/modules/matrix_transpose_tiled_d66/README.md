# Shared-Memory Tiled Matrix Transpose Kernel (`matrix_transpose_tiled_d66`)

> Category: **GPU Linear Algebra** | Language: **CUDA C++**

## Overview

Loads a 16-row tile into padded shared memory with one thread per element, synchronizes, and writes the transposed tile back into a rows-by-16 transposed layout using bank-conflict-free padded strides.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one coalesced load and one coalesced store per element` |
| **Space Complexity** | `O(TILE^2) padded shared tile per block` |

## Mathematical & Safety Invariants

- Every output element equals the input element at the swapped row and column and the total element count is preserved.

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
