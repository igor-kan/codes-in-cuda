# Separable Binomial Gaussian Blur 5-Tap Kernel (`gaussian_blur_separable_d65`)

> Category: **GPU Image Analytics** | Language: **CUDA C++**

## Overview

Applies a normalized five-tap binomial Gaussian in both axes by computing five horizontally blurred rows in registers and combining them vertically, with clamped edge sampling at the image borders.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) twenty-five clamped taps per output pixel in fused form` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- A constant image is reproduced exactly and every output is a convex combination of the input neighbourhood.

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
