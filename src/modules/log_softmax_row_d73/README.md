# Numerically Stable Row Log-Softmax Shared Reduction Kernel (`log_softmax_row_d73`)

> Category: **Deep Learning Kernels** | Language: **CUDA C++**

## Overview

Computes per-row log-softmax normalization by finding the maximum logit, accumulating shifted exponentials in shared memory, and emitting each logit minus the log-sum-exp.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(R * C / P) one max pass, one exponential sum pass, and one log subtraction per row` |
| **Space Complexity** | `O(BlockDim) shared reduction buffers per block` |

## Mathematical & Safety Invariants

- Exponentiated shifted logits never overflow because the row maximum is subtracted first.
- Exponentiating the log-softmax output sums to one for every row.
- Shared reductions use power-of-two tree halving with synchronization barriers.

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
