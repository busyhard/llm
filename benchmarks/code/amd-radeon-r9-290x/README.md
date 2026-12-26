# Coding LLMs on AMD Radeon R9 290X 4 GB

Benchmark results for running coding LLMs on AMD Radeon R9 290X 4 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, such as when a coding request includes large files or repository context. Short coding prompts will usually generate faster until their active context reaches a similar token count.

## Test Configuration

- GPU: AMD Radeon R9 290X 4 GB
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
| Qwen 2.5 Coder 1.5B Instruct Q8 | 4096 | 42.00 | 95.15 | 7.60 | 13.16 | 49.59 | 0/29 | CPU-only baseline 4 threads |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 4096 | 73.81 | 54.14 | 10.24 | 9.76 | 84.05 | 0/37 | CPU-only baseline 4 threads |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 164.75 | 24.26 | 21.12 | 4.73 | 185.87 | 0/29 | CPU-only baseline 4 threads |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 4096 | 17.55 | 227.67 | 6.36 | 15.73 | 23.91 | 0/29 | CPU-only baseline 20 threads |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 4096 | 31.36 | 127.41 | 7.94 | 12.59 | 39.30 | 0/37 | CPU-only baseline 20 threads |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 65.62 | 60.90 | 16.69 | 5.99 | 82.32 | 0/29 | CPU-only baseline 20 threads |

### GPU-assisted results

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers/total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 2048 | 7.79 | 249.97 | 2.36 | 42.32 | 10.16 | 29/29 | |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 4096 | 26.37 | 151.51 | 2.50 | 40.03 | 28.87 | 29/29 | |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 8192 | 95.50 | 84.73 | 2.85 | 35.05 | 98.35 | 29/29 | |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 16384 | 361.67 | 45.02 | 3.46 | 28.91 | 365.13 | 29/29 | |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 32768 | 1406.14 | 23.23 | 4.58 | 21.82 | 1410.72 | 29/29 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 2048 | 14.18 | 137.36 | 2.89 | 34.61 | 17.07 | 37/37 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 4096 | 46.85 | 85.30 | 3.06 | 32.72 | 49.91 | 37/37 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 8192 | 167.00 | 48.46 | 3.44 | 29.07 | 170.44 | 37/37 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 16384 | 626.44 | 25.99 | 4.23 | 23.65 | 630.66 | 37/37 | |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 2048 | 82.97 | 23.48 | 7.27 | 13.75 | 90.24 | 23/29 | CPU offload |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 217.68 | 18.36 | 8.96 | 11.16 | 226.64 | 22/29 | CPU offload |