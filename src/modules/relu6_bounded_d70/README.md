# Bounded ReLU6 Activation Saturation Kernel (`relu6_bounded_d70`)

> Category: **Deep Learning Kernels** | Language: **CUDA C++**

## Overview

Applies the ReLU6 activation that rectifies negative values to zero and saturates positive values at a fixed upper bound of six, as used in mobile-friendly quantized networks.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) two min-max comparisons per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every output lies in the closed interval between zero and six.
- Inputs already inside the interval are returned unchanged.
- The transform is monotone non-decreasing.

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
