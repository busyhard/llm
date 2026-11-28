# Chat LLMs on AMD Radeon R9 290X 4 GB

Benchmark results for running chat LLMs on AMD Radeon R9 290X 4 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, not an otherwise empty chat configured with the same context limit. Interactive chat is usually faster until its actual conversation history reaches a similar token count.

## Test Configuration

- GPU: AMD Radeon R9 290X 4 GB
- CPU: Intel Core i9-10850K (4 threads only)
- RAM: 16 GB DDR4-3200
- Tool: koboldcpp v1.125.1, Vulkan backend
- Quantize KV cache: f16
- Parameters:
    - 4 threads
    - 512 batch size

### CPU-only baseline (4K context)

This reference run uses the same 4K context, batch size, thread count, model, and KV-cache quantization as the GPU-assisted runs below. All model layers are processed on the CPU.

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers / total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Gemma 3 1B Instruct Q8 | 4096 | 21.23 | 188.27 | 4.01 | 24.94 | 25.23 | 0/27 | CPU-only baseline |
| Gemma 3 4B Instruct Q4_K_M | 4096 | 80.98 | 49.35 | 10.09 | 9.91 | 91.07 | 0/35 | CPU-only baseline |
| Qwen 2.5 1.5B Instruct Q8 | 4096 | 41.95 | 95.27 | 7.51 | 13.32 | 49.45 | 0/29 | CPU-only baseline |
| Qwen 2.5 3B Instruct Q4_K_M | 4096 | 75.83 | 52.70 | 10.47 | 9.55 | 86.29 | 0/37 | CPU-only baseline |
| Qwen 3 4B Instruct Q4_K_M | 4096 | 120.94 | 33.04 | 21.41 | 4.67 | 142.34 | 0/37 | CPU-only baseline |

### GPU-assisted results

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers/total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Gemma 3 1B Instruct Q8 | 4096 | 6.76 | 591.47 | 2.26 | 44.25 | 9.02 | 27/27 | |
| Gemma 3 1B Instruct Q8 | 8192 | 16.66 | 485.66 | 2.3 | 43.54 | 18.96 | 27/27 | |
| Gemma 3 1B Instruct Q8 | 16384 | 45.05 | 361.47 | 2.36 | 42.34 | 47.41 | 27/27 | |
| Gemma 3 1B Instruct Q8 | 32768 | 135.81 | 240.54 | 2.59 | 38.6 | 138.4 | 27/27 | |
| Gemma 3 1B Instruct Q8 | 65536 | 453.64 | 144.25 | 2.95 | 33.94 | 456.59 | 27/27 | |
| Gemma 3 4B Instruct Q4_K_M | 4096 | 13.87 | 288.15 | 3.58 | 27.95 | 17.45 | 35/35 | |
| Gemma 3 4B Instruct Q4_K_M | 8192 | 27.89 | 290.17 | 3.6 | 27.81 | 31.48 | 35/35 | |
| Gemma 3 4B Instruct Q4_K_M | 16384 | 57.82 | 281.64 | 3.89 | 25.71 | 61.71 | 35/35 | |
| Gemma 3 4B Instruct Q4_K_M | 32768 | 176.93 | 184.64 | 4.37 | 22.88 | 181.3 | 35/35 | |
| Qwen 2.5 1.5B Instruct Q8 | 4096 | 27.28 | 146.48 | 2.69 | 37.22 | 29.97 | 29/29 | |
| Qwen 2.5 1.5B Instruct Q8 | 8192 | 95.51 | 84.72 | 2.83 | 35.39 | 98.34 | 29/29 | |
| Qwen 2.5 1.5B Instruct Q8 | 16384 | 361.72 | 45.02 | 3.41 | 29.3 | 365.13 | 29/29 | |
| Qwen 2.5 1.5B Instruct Q8 | 32768 | 1405.93 | 23.24 | 4.57 | 21.91 | 1410.49 | 29/29 | |
| Qwen 2.5 3B Instruct Q4_K_M | 4096 | 46.86 | 85.27 | 3.03 | 33.01 | 49.89 | 37/37 | |
| Qwen 2.5 3B Instruct Q4_K_M | 8192 | 166.98 | 48.46 | 3.42 | 29.23 | 170.4 | 37/37 | |
| Qwen 2.5 3B Instruct Q4_K_M | 16384 | 626.43 | 25.99 | 4.21 | 23.77 | 630.64 | 37/37 | |
| Qwen 3 4B Instruct Q4_K_M | 4096 | 85.61 | 46.68 | 4.39 | 22.77 | 90.00 | 37/37 | |
| Qwen 3 4B Instruct Q4_K_M | 8192 | 319.25 | 25.35 | 10.72 | 9.33 | 329.97 | 33/37 | CPU offload |
| Qwen 3 4B Instruct Q4_K_M | 16384 | 1302.67 | 12.50 | 37.03 | 2.70 | 1339.70 | 25/37 | CPU offload |