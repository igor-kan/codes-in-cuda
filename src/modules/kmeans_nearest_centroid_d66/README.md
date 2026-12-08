# Nearest-Centroid Assignment Quantization Kernel (`kmeans_nearest_centroid_d66`)

> Category: **GPU Clustering Kernels** | Language: **CUDA C++**

## Overview

Assigns each scalar sample to the nearest of four fixed centroid levels by scanning absolute distances, writing the winning centroid index as the quantized label.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * N / P) distance comparisons for K = 4 fixed centroids` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Every emitted label lies in the closed range zero through three and the nearest centroid distance is minimal.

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
