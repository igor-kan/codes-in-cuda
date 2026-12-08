# Five-Tap One-Dimensional Edge-Detection Convolution Kernel (`conv1d_edge_detect_d66`)

> Category: **GPU Signal Analytics** | Language: **CUDA C++**

## Overview

Applies an antisymmetric five-tap derivative stencil with clamped border sampling to every signal sample and emits the absolute gradient magnitude of the response.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(5 * N / P) clamped five-tap stencil per sample` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Constant signals produce zero response and the output magnitude is always non-negative.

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
