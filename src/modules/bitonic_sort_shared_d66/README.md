# Sixteen-Element Shared-Memory Bitonic Sorting Network Kernel (`bitonic_sort_shared_d66`)

> Category: **GPU Sorting Primitives** | Language: **CUDA C++**

## Overview

Sorts each independent sixteen-element group in shared memory through sixteen parallel bitonic compare-exchange stages with alternating ascending and descending merge directions.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log^2 B) parallel compare-exchange stages for block size B = 16` |
| **Space Complexity** | `O(B) shared-memory sorting buffer` |

## Mathematical & Safety Invariants

- Each sorted group is non-decreasing and the multiset of values is preserved.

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
