# Batched Quadratic Newton-Raphson Square Root Iteration Kernel (`newton_sqrt_batch_d61`)

> Category: **GPU Numerical Methods** | Language: **CUDA C++**

## Overview

Runs a fixed count of Newton-Raphson refinements from a unit-or-value seed to approximate the square root of every non-negative input in parallel.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K / P) fixed-iteration Newton x <- (x + a/x) / 2 refinement` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Non-positive inputs map to zero and positive outputs satisfy x * x close to the input.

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
