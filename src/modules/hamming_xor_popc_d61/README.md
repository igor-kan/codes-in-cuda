# Bitwise XOR Hamming Distance Population-Count Kernel (`hamming_xor_popc_d61`)

> Category: **GPU Bit Analytics** | Language: **CUDA C++**

## Overview

Reinterprets packed float payloads as 32-bit words, XORs each adjacent pair, and returns the hardware population count as the Hamming distance between the two bit patterns.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) single XOR and population count per packed word pair` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every distance is an integer in [0, 32] and equal bit patterns report zero distance.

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
