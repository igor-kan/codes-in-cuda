# Mandelbrot Critical Orbit Escape-Time Iteration Kernel (`mandelbrot_escape_d61`)

> Category: **GPU Fractal Kernels** | Language: **CUDA C++**

## Overview

Maps each linear pixel index onto the complex rectangle [-2, 1] x [-1, 1] and iterates z <- z * z + c until the escape radius or the iteration cap, reporting normalized escape time.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(I / P) quadratic complex orbit iterations per pixel` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every normalized escape value lies in [0, 1] and the escape radius check uses the squared modulus.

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
