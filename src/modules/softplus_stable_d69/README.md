# Numerically Stable Softplus Activation Kernel (`softplus_stable_d69`)

> Category: **Deep Learning Kernels** | Language: **CUDA C++**

## Overview

Evaluates the softplus activation log(1 + exp(x)) for every element, switching to the identity above a safe threshold so large positive inputs never overflow the exponential.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one exponential and one log1p per element below threshold` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every activation is strictly positive.
- The function is monotonically increasing over the real line.
- Large inputs beyond the threshold pass through unchanged.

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
