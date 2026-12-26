# Chat LLMs on AMD Radeon RX Vega 64 8 GB

Benchmark results for running chat LLMs on AMD Radeon RX Vega 64 8 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, not an otherwise empty chat configured with the same context limit. Interactive chat is usually faster until its actual conversation history reaches a similar token count.

## Test Configuration

- GPU: AMD Radeon RX Vega 64 8 GB
- CPU: Intel Core i9-10850K (4 threads only)
- RAM: 16 GB DDR4-3200
- Tool: koboldcpp v1.125.1, Vulkan backend
- Quantize KV cache: f16
- Parameters:
    - 4 threads
    - 512 batch size

### CPU-only baseline 4 threads (4K context)

This reference run uses the same 4K context, batch size, thread count, model, and KV-cache quantization as the GPU-assisted runs below. All model layers are processed on the CPU.

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers / total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Gemma 3 4B Instruct Q4_K_M | 4096 | 276.42 | 52.29 | 9.78 | 10.22 | 86.21 | 0/35 | CPU-only baseline 4 threads |
| Gemma 4 E4B Instruct Q4_K_M | 4096 | 57.69 | 69.27 | 11.78 | 8.49 | 69.46 | 0/43 | CPU-only baseline 4 threads |
| Qwen 2.5 7B Instruct Q4_K_M | 4096 | 164.42 | 24.3 | 20.91 | 4.78 | 185.33 | 0/29 | CPU-only baseline 4 threads |
| Qwen 3 4B Instruct Q4_K_M | 4096 | 103.27 | 38.69 | 21.38 | 4.68 | 124.65 | 0/37 | CPU-only baseline 4 threads |
| Qwen 3 VL 8B Instruct Q4_K_M | 4096 | 180.31 | 22.16 | 27.73 | 3.61 | 208.04 | 0/37 | CPU-only baseline 4 threads |
| Meta Llama 3.1 8B Instruct Q4_K_M | 4096 | 180.28 | 22.17 | 25.79 | 3.88 | 206.07 | 0/33 | CPU-only baseline 4 threads |
| Gemma 3 4B Instruct Q4_K_M | 4096 | 32.38 | 123.41 | 9.75 | 10.26 | 42.13 | 0/35 | CPU-only baseline 20 threads |
| Gemma 4 E4B Instruct Q4_K_M | 4096 | 24.94 | 160.22 | 10.95 | 9.13 | 35.89 | 0/43 | CPU-only baseline 20 threads |
| Qwen 2.5 7B Instruct Q4_K_M | 4096 | 64.08 | 62.36 | 17.12 | 5.84 | 81.20 | 0/29 | CPU-only baseline 20 threads |
| Qwen 3 4B Instruct Q4_K_M | 4096 | 42.38 | 94.29 | 14.94 | 6.69 | 57.32 | 0/37 | CPU-only baseline 20 threads |
| Qwen 3 VL 8B Instruct Q4_K_M | 4096 | 71.98 | 55.51 | 27.57 | 3.63 | 99.55 | 0/37 | CPU-only baseline 20 threads |
| Meta Llama 3.1 8B Instruct Q4_K_M | 4096 | 70.31 | 56.83 | 20.27 | 4.93 | 90.58 | 0/33 | CPU-only baseline 20 threads |

### GPU-assisted results

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers/total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Gemma 3 4B Instruct Q4_K_M | 4096 | 14.04 | 284.6 | 1.81 | 55.22 | 15.85 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 8192 | 34.46 | 234.82 | 1.86 | 53.65 | 36.32 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 16384 | 90.32 | 180.29 | 1.94 | 51.49 | 92.26 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 32768 | 262.09 | 124.64 | 2.11 | 47.46 | 264.2 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 65536 | 844.69 | 77.47 | 2.41 | 41.55 | 847.1 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 131072 | 3072.43 | 42.63 | 3.05 | 32.79 | 3075.48 | 35/35 |  |
| Gemma 4 E4B Instruct Q4_K_M | 4096 | 13.51 | 295.85 | 2.31 | 43.23 | 15.82 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 8192 | 31.8 | 254.47 | 2.42 | 41.25 | 34.22 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 16384 | 101.65 | 160.2 | 2.68 | 37.26 | 104.33 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 32768 | 358.38 | 91.16 | 3.19 | 31.32 | 361.57 | 43/43 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 4096 | 14.27 | 280.05 | 2.32 | 43.14 | 16.59 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 8192 | 33.92 | 238.55 | 2.6 | 38.52 | 36.52 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 16384 | 94.06 | 173.12 | 3.2 | 31.25 | 97.26 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 32768 | 293.17 | 111.43 | 4.19 | 23.87 | 297.36 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 65536 | 1033.48 | 63.32 | 28.76 | 3.48 | 1062.24 | 26/29 | CPU offload |
| Qwen 3 4B Instruct 2507 Q4_K_M | 4096 | 10.91 | 366.27 | 2.18 | 45.81 | 13.09 | 37/37 |  |
| Qwen 3 4B Instruct 2507 Q4_K_M | 8192 | 31.49 | 256.98 | 2.86 | 34.94 | 34.35 | 37/37 |  |
| Qwen 3 4B Instruct 2507 Q4_K_M | 16384 | 101.96 | 159.7 | 4.26 | 23.47 | 106.22 | 37/37 |  |
| Qwen 3 4B Instruct 2507 Q4_K_M | 32768 | 364.41 | 89.65 | 11.77 | 8.5 | 376.18 | 36/37 | CPU offload |
| Qwen 3 VL 8B Instruct Q4_K_M | 4096 | 16.44 | 243.11 | 2.84 | 35.24 | 19.27 | 37/37 |  |
| Qwen 3 VL 8B Instruct Q4_K_M | 8192 | 42.86 | 188.81 | 3.58 | 27.95 | 46.43 | 37/37 |  |
| Qwen 3 VL 8B Instruct Q4_K_M | 16384 | 124.89 | 130.39 | 4.95 | 20.19 | 129.84 | 37/37 |  |
| Qwen 3 VL 8B Instruct Q4_K_M | 32768 | 422.38 | 77.34 | 47.19 | 2.12 | 469.56 | 27/37 | CPU offload |
| Meta Llama 3.1 8B Instruct Q4_K_M | 4096 | 15.87 | 251.88 | 2.67 | 37.4 | 18.54 | 33/33 |  |
| Meta Llama 3.1 8B Instruct Q4_K_M | 8192 | 40.77 | 198.5 | 3.35 | 29.84 | 44.12 | 33/33 |  |
| Meta Llama 3.1 8B Instruct Q4_K_M | 16384 | 116.27 | 140.06 | 4.55 | 22 | 120.81 | 33/33 |  |
| Meta Llama 3.1 8B Instruct Q4_K_M | 32768 | 383.27 | 85.23 | 31.62 | 3.16 | 414.89 | 27/33 | CPU offload |
