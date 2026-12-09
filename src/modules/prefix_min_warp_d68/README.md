# Warp-Shuffle Inclusive Prefix Minimum Scan Kernel (`prefix_min_warp_d68`)

> Category: **Parallel Primitives** | Language: **CUDA C++**

## Overview

Computes an inclusive prefix minimum inside each 32-lane warp by chaining five shuffle-up steps that fold each lane's running minimum with the prefix minimum of its lower lane window.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P * log2(WarpSize)) shuffle-up steps per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Each output is the minimum of the inputs at or before its index within the warp.
- The prefix minimum sequence is monotone non-increasing.
- Lane zero always reproduces its own input value.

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
