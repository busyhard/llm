# Coding LLMs on Nvidia GeForce GTX 980 Ti 6 GB

Benchmark results for running coding LLMs on Nvidia GeForce GTX 980 Ti 6 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, such as when a coding request includes large files or repository context. Short coding prompts will usually generate faster until their active context reaches a similar token count.

## Test Configuration

- GPU: Nvidia GeForce GTX 980 Ti 6 GB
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
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 2048 | 2.28 | 853.26 | 2.99 | 33.5 | 5.27 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 4096 | 5.72 | 698.48 | 3.13 | 31.99 | 8.85 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 8192 | 13.86 | 583.96 | 3.39 | 29.52 | 17.24 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 16384 | 35.31 | 461.16 | 3.9 | 25.65 | 39.21 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 32768 | 98.57 | 331.43 | 4.91 | 20.37 | 103.47 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 65536 | 306.7 | 213.36 | 6.91 | 14.48 | 313.6 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 131072 | 1076.24 | 121.69 | 57.42 | 1.74 | 1133.66 | 29/37 | CPU offload |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 2048 | 5 | 389.6 | 5.39 | 18.56 | 10.39 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 12.23 | 326.71 | 5.76 | 17.37 | 17.99 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 8192 | 28.5 | 283.94 | 6.48 | 15.42 | 34.98 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 16384 | 68.62 | 237.29 | 9.6 | 10.41 | 78.23 | 28/29 | CPU offload |
