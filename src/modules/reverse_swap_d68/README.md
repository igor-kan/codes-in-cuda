# Out-of-Place Buffer Reversal Kernel (`reverse_swap_d68`)

> Category: **GPU Data Movement** | Language: **CUDA C++**

## Overview

Writes the reversed order of an input buffer by reading each element from its mirrored index n - 1 - i, enabling coalesced reads from opposite ends of the array without shared-memory staging.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one mirrored load and store per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Reversing twice restores the original sequence.
- The output is a permutation of the input multiset.
- The first and last outputs correspond to the last and first inputs.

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
