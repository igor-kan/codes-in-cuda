# Bank-Conflict-Padded 16x16 Shared-Memory Transpose Kernel (`transpose_tiled_d1223`)

> Category: **GPU Linear Algebra** | Language: **CUDA C++**

## Overview

Transposes row-major 16x16 float tiles through a [16][17] padded shared array eliminating 32-way shared-memory bank conflicts.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / B) coalesced global reads and writes via padded SRAM` |
| **Space Complexity** | `O(16 * 17) shared tile` |

## Mathematical & Safety Invariants

- Out[c, r] == In[r, c] for all indices inside the tile.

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
