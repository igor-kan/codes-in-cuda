# Binary Focal Loss with Probability Clamp Kernel (`focal_loss_binary_d71`)

> Category: **Deep Learning Kernels** | Language: **CUDA C++**

## Overview

Evaluates binary focal loss -alpha * (1 - p_t)^gamma * log(p_t) with a symmetric probability clamp that prevents logarithm and power underflow for hard examples.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) one clamp, one power, and one logarithm per element` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Confident correct predictions yield loss strictly below uniform predictions.
- The clamped probability never reaches zero or one.
- Loss is non-negative for all inputs.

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
