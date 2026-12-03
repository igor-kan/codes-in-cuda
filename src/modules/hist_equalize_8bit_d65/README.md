# Single-Block 8-Bit Histogram Equalization Kernel (`hist_equalize_8bit_d65`)

> Category: **GPU Image Analytics** | Language: **CUDA C++**

## Overview

Builds a 256-bin shared-memory intensity histogram with atomics, converts it into a cumulative distribution in one thread, and remaps every sample to its equalized 8-bit intensity.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P + B) privatized shared histogram, prefix scan, and remap` |
| **Space Complexity** | `O(B) shared histogram and CDF for B = 256 bins` |

## Mathematical & Safety Invariants

- A constant input image maps to a constant output and the equalized values stay inside zero and 255.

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
