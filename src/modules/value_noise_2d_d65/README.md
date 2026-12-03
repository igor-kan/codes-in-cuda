# Lattice-Hashed Bilinear Value Noise Field Kernel (`value_noise_2d_d65`)

> Category: **GPU Procedural Analytics** | Language: **CUDA C++**

## Overview

Hashes the four integer lattice corners surrounding each scaled pixel coordinate, smooths the interpolation fractions with the cubic fade polynomial, and bilinearly blends the corner values into a bounded noise field.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) constant-time hash and four-corner bilinear blend per pixel` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every noise sample lies in the closed unit interval and lattice-aligned coordinates reproduce exact corner hashes.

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
