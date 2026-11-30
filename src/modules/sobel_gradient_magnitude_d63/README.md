# 3x3 Sobel Gradient Magnitude-Squared Edge Detector Kernel (`sobel_gradient_magnitude_d63`)

> Category: **GPU Image Analytics** | Language: **CUDA C++**

## Overview

Computes the exact 3x3 Sobel horizontal and vertical response for every interior pixel of a row-major image and emits the squared gradient magnitude while zeroing the one-pixel border.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one six-tap horizontal and vertical gradient pass per pixel` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Border pixels are exactly zero and the magnitude-squared response is non-negative for every interior pixel.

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
