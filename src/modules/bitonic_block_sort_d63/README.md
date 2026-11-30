# In-Shared-Memory Bitonic Sorting Network Kernel (`bitonic_block_sort_d63`)

> Category: **GPU Parallel Sorting** | Language: **CUDA C++**

## Overview

Loads each 256-element tile into shared memory, zero-extends the final partial tile with a positive sentinel, and applies the complete bitonic compare-exchange network to emit each tile in ascending order.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O((log2 B)^2 / 2) compare-exchange stages over a B-element shared tile` |
| **Space Complexity** | `O(B) shared memory per block` |

## Mathematical & Safety Invariants

- Each output tile is non-decreasing and padding sentinels never displace a valid element from the written range.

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
