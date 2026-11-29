# MurmurHash3 Finalizer Avalanche Mixing Kernel (`murmur3_avalanche_mix_d62`)

> Category: **GPU Hash Kernels** | Language: **CUDA C++**

## Overview

Applies the MurmurHash3 32-bit finalizer (two odd multipliers and three xor-shift stages) to every key salted by its linear index, producing well-dispersed bucketable hashes.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) three multiply-shift avalanche rounds per key` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every mixed word depends on all 32 input bits and the salt changes the bucket for a nonzero fraction of keys.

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
