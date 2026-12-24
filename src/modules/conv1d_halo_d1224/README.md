# Shared-Memory Halo-Loaded 1D 5-Tap Convolution Stencil Kernel (`conv1d_halo_d1224`)

> Category: **GPU Stencil Kernels** | Language: **CUDA C++**

## Overview

Loads a 256-element block tile plus left/right halos into __shared__ memory before evaluating symmetric 5-tap convolution.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / B) coalesced SRAM tile with 2-element boundary halos` |
| **Space Complexity** | `O(B + 4) shared memory` |

## Mathematical & Safety Invariants

- Eliminates redundant global reads across overlapping filter windows.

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
