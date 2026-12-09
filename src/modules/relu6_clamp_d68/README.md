# ReLU6 Bounded Rectified Linear Unit Kernel (`relu6_clamp_d68`)

> Category: **Deep Learning Kernels** | Language: **CUDA C++**

## Overview

Applies the ReLU6 activation min(max(x, 0), 6) to every element, zeroing negative activations and saturating any value above six so quantized inference stays in a fixed six-unit range.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) two clamp operations per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every output lies in the closed interval from zero to six.
- Negative inputs map to zero and inputs at or above six map to six.
- The activation is monotone non-decreasing.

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
