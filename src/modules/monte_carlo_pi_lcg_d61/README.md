# Per-Thread LCG Monte Carlo Pi Quadrature Estimator Kernel (`monte_carlo_pi_lcg_d61`)

> Category: **GPU Stochastic Simulation** | Language: **CUDA C++**

## Overview

Generates two 16-bit uniform deviates per sample from an LCG state and returns the quarter-circle hit ratio scaled by four as a per-thread pi estimate.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(S / P) linear congruential rejection sampling per thread` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Each thread estimate lies in [0, 4] regardless of the random state.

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
