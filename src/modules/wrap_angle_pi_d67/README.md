# Periodic Angle Wrap Into Closed Pi Interval Kernel (`wrap_angle_pi_d67`)

> Category: **GPU Geometry Kernels** | Language: **CUDA C++**

## Overview

Folds every input angle into the half-open interval from minus pi to pi by reducing modulo two pi and shifting negative remainders back into range, keeping bearings continuous across full turns.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one fmod and one conditional correction per angle` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every wrapped angle lies within minus pi to pi and differs from its input by an exact multiple of two pi.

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
