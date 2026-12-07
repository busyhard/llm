# Coding LLMs on AMD Radeon R9 390X 8 GB

Benchmark results for running coding LLMs on AMD Radeon R9 390X 8 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, such as when a coding request includes large files or repository context. Short coding prompts will usually generate faster until their active context reaches a similar token count.

## Test Configuration

- GPU: AMD Radeon R9 390X 8 GB
- CPU: Intel Core i9-10850K (4 threads only)
- RAM: 16 GB DDR4-3200
- Tool: koboldcpp v1.125.1, Vulkan backend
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
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 2048 | 12.75 | 152.74 | 2.75 | 36.36 | 15.50 | 37/37 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 4096 | 41.61 | 96.05 | 2.90 | 34.47 | 44.51 | 37/37 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 8192 | 148.10 | 54.64 | 3.27 | 30.57 | 151.37 | 37/37 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 16384 | 557.19 | 29.23 | 4.04 | 24.73 | 561.23 | 37/37 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 32768 | 2160.50 | 15.12 | 5.42 | 18.43 | 2165.93 | 37/37 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 65536 | 8462.72 | 7.73 | 8.02 | 12.46 | 8470.74 | 37/37 | 256 batch size |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 2048 | 21.42 | 90.93 | 4.11 | 24.32 | 25.54 | 29/29 | |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 64.92 | 61.56 | 4.42 | 22.63 | 69.33 | 29/29 | |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 8192 | 218.18 | 37.09 | 4.96 | 20.17 | 223.13 | 29/29 | |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 16384 | 790.03 | 20.61 | 6.01 | 16.63 | 796.04 | 29/29 | |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 32768 | 3025.66 | 10.80 | 8.05 | 12.42 | 3033.71 | 29/29 | 256 batch size |