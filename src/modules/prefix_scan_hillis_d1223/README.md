# Shared-Memory Hillis-Steele Inclusive Prefix Scan Kernel (`prefix_scan_hillis_d1223`)

> Category: **GPU Scans** | Language: **CUDA C++**

## Overview

Computes inclusive prefix sums across a 256-lane thread block in shared memory using double-buffered stage barriers.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log B) parallel step-doubling CTA scan` |
| **Space Complexity** | `O(B) shared memory` |

## Mathematical & Safety Invariants

- Output lane i equals sum_{j<=i} input[j] within block bounds.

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
