# Reflected Gray Code to Binary Prefix-XOR Decoder Kernel (`gray_code_decode_d62`)

> Category: **GPU Bit Analytics** | Language: **CUDA C++**

## Overview

Reinterprets each packed float payload as a 32-bit word holding a reflected Gray code and recovers the corresponding binary value through the standard descending prefix-XOR fold.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) five shifted XOR folds per packed word` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Each recovered binary word differs from its Gray neighbor in exactly one adjacent bit plane.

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
