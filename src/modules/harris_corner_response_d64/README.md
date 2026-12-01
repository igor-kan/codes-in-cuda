# Harris Corner Structure-Tensor Response Kernel (`harris_corner_response_d64`)

> Category: **GPU Image Analytics** | Language: **CUDA C++**

## Overview

Accumulates the 3x3 structure tensor of central-difference gradients for every interior pixel and emits the Harris cornerness det(M) - k * trace(M)^2 with k equal to 0.04.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) nine central-difference gradient taps per interior pixel` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Border pixels are exactly zero and every interior cornerness response is finite.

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
