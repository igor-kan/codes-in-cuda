# Batched HSV to RGB Color Space Conversion Kernel (`hsv_to_rgb_convert_d72`)

> Category: **Image & Signal Processing** | Language: **CUDA C++**

## Overview

Converts packed hue, saturation, and value triples into RGB channels using wrapped hue sextant selection, clamped saturation and value, and piecewise linear chroma interpolation.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N / P) sextant selection and three channel lerps per pixel` |
| **Space Complexity** | `O(1) registers per thread` |

## Mathematical & Safety Invariants

- Achromatic pixels with zero saturation yield equal RGB channels.
- Hue values wrap around to the unit interval.
- All output channels remain within the closed zero-to-one range.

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
