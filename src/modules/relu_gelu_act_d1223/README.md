# Grid-Stride Fused Tanh-Approximation GELU Activation Kernel (`relu_gelu_act_d1223`)

> Category: **GPU Neural Activations** | Language: **CUDA C++**

## Overview

Evaluates Hendrycks-Gimpel tanh-approximation GELU(x) across float tensors using grid-stride hardware intrinsics.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / (G * B)) elementwise memory-bound pass` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Outputs remain finite and monotonically approach x for large positive inputs.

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
