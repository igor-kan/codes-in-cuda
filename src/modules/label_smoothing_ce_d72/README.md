# Label-Smoothed Cross-Entropy Loss Kernel (`label_smoothing_ce_d72`)

> Category: **Deep Learning Kernels** | Language: **CUDA C++**

## Overview

Computes per-element label-smoothed cross-entropy loss by mixing the hard target with a uniform class prior and accumulating the negative log-likelihood of the clamped predicted probability.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one smoothed target mix and clamped logarithm per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Loss is non-negative for all valid probabilities.
- Setting epsilon to zero recovers the plain negative log-likelihood.
- Predicted probabilities are clamped away from zero before logarithm evaluation.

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
