# Squared Deviation From Target Kernel (`squared_deviation_d68`)

> Category: **GPU Signal Analytics** | Language: **CUDA C++**

## Overview

Computes the squared deviation (x - c)^2 of every element from a fixed target constant, producing the per-sample error energy used by variance and residual diagnostics.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one subtract and one square per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- The output is always non-negative.
- Elements equal to the target produce exactly zero deviation.
- Deviations equidistant from the target produce equal outputs.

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
