# 1D Unsharp Mask Edge Enhancement Kernel (`unsharp_mask_1d_d71`)

> Category: **Image & Signal Processing** | Language: **CUDA C++**

## Overview

Sharpens a one-dimensional signal by subtracting a clipped neighbor average blur from each sample and adding an amplification-weighted high-pass residual.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) clipped four-neighbor local average and high-pass amplification` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Constant signals remain unchanged because the high-pass residual vanishes.
- Boundary samples use clamped edge replication.
- Each output is computed from at most five neighboring inputs.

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
