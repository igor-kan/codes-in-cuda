# Single-Level Haar Wavelet Approximation and Detail Decomposition Kernel (`haar_wavelet_level_d62`)

> Category: **GPU Wavelet Transforms** | Language: **CUDA C++**

## Overview

Splits each adjacent sample pair into a normalized approximation coefficient and a normalized detail coefficient, writing the low band in the first half and the high band in the second half of the output buffer.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one pairwise sum and difference per decimated output` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- The energy of the approximation band plus the detail band equals the input energy (Parseval) for an even-length signal.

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
