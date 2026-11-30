# Four-Tap Causal One-Dimensional Convolution Kernel (`causal_conv1d_d63`)

> Category: **GPU Signal Processing** | Language: **CUDA C++**

## Overview

Applies a fixed four-tap causal finite-impulse-response filter in constant memory, accumulating only past samples so every output depends exclusively on the current and preceding signal values.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * Taps / P) one zero-padded weighted window per output sample` |
| **Space Complexity** | `O(Taps) constant-memory taps` |

## Mathematical & Safety Invariants

- The first output equals the leading tap times the first sample, and non-negative inputs yield non-negative outputs.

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
