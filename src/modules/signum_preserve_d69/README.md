# Sign-Preserving Signum Kernel With Zero Guard (`signum_preserve_d69`)

> Category: **GPU Signal Analytics** | Language: **CUDA C++**

## Overview

Maps each element to its sign, returning positive one for positive values, negative one for negative values, and exactly zero for zero inputs so the zero guard is preserved bit-for-bit.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) two comparisons and one branch per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- The output is always one of negative one, zero, or positive one.
- Zero inputs map exactly to zero.
- The output sign always matches the input sign.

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
