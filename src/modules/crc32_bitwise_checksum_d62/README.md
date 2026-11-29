# Bitwise CRC-32 IEEE Polynomial Checksum Kernel (`crc32_bitwise_checksum_d62`)

> Category: **GPU Checksums** | Language: **CUDA C++**

## Overview

Folds each packed 32-bit word through four bytes of the reflected CRC-32 IEEE polynomial using branch-free mask arithmetic and reports the complemented running remainder.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) eight conditional shift rounds per payload byte` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Re-processing any word through a fresh accumulator is deterministic and the CRC of an empty suffix is the all-ones seed.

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
