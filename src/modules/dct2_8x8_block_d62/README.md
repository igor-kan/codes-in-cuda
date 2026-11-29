# Separable 8x8 DCT-II Orthonormal Block Transform Kernel (`dct2_8x8_block_d62`)

> Category: **GPU Image Transforms** | Language: **CUDA C++**

## Overview

Evaluates the orthonormal two-dimensional DCT-II on each 8x8 block with one thread per block, weighting the DC row and column by 1/sqrt(2) and normalizing by 1/sqrt(8).

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(64 / P) four nested cosine accumulations per block coefficient` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- The DC coefficient equals the block mean scaled by eight and the inverse transform reconstructs the block exactly in exact arithmetic.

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
