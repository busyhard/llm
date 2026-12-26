# Coding LLMs on AMD Radeon RX Vega 64 8 GB

Benchmark results for running coding LLMs on AMD Radeon RX Vega 64 8 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, such as when a coding request includes large files or repository context. Short coding prompts will usually generate faster until their active context reaches a similar token count.

## Test Configuration

- GPU: AMD Radeon RX Vega 64 8 GB
- CPU: Intel Core i9-10850K (4 threads only)
- RAM: 16 GB DDR4-3200
- Tool: koboldcpp v1.125.1, Vulkan
- Quantize KV cache: f16
- Parameters:
    - 4 threads
    - 512 batch size

## Results

### CPU-only baseline (4K context)

This reference run uses the same 4K context, batch size, thread count, model, and KV-cache quantization as the GPU-assisted 4K run below. All model layers are processed on the CPU.

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers / total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 4096 | 73.81 | 54.14 | 10.24 | 9.76 | 84.05 | 0/37 | CPU-only baseline 4 threads |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 164.75 | 24.26 | 21.12 | 4.73 | 185.87 | 0/29 | CPU-only baseline 4 threads |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 4096 | 31.36 | 127.41 | 7.94 | 12.59 | 39.30 | 0/37 | CPU-only baseline 20 threads |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 65.62 | 60.90 | 16.69 | 5.99 | 82.32 | 0/29 | CPU-only baseline 20 threads |

### GPU-assisted results

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers/total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 2048 | 3.02 | 644.18 | 1.29 | 77.22 | 4.32 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 4096 | 7.24 | 551.55 | 1.39 | 71.84 | 8.64 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 8192 | 19.35 | 418.28 | 1.58 | 63.17 | 20.93 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 16384 | 58.21 | 279.74 | 1.94 | 51.6 | 60.15 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 32768 | 194.17 | 168.25 | 2.65 | 37.66 | 196.82 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 65536 | 698.24 | 93.72 | 4.1 | 24.37 | 702.35 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 131072 | 2638 | 49.65 | 6.79 | 14.72 | 2644.79 | 37/37 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 2048 | 6.29 | 309.9 | 2.2 | 45.56 | 8.48 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 14.35 | 278.56 | 2.37 | 42.27 | 16.71 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 8192 | 35.47 | 228.16 | 2.66 | 37.64 | 38.12 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 16384 | 97.55 | 166.93 | 3.23 | 30.92 | 100.79 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 32768 | 300.29 | 108.79 | 4.32 | 23.16 | 304.61 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 65536 | 1027.23 | 63.7 | 28.86 | 3.47 | 1056.09 | 26/29 | CPU offload |
