# Coding LLMs on Nvidia GeForce GTX 780 Ti 3 GB

Benchmark results for running coding LLMs on Nvidia GeForce GTX 780 Ti 3 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, such as when a coding request includes large files or repository context. Short coding prompts will usually generate faster until their active context reaches a similar token count.

## Test Configuration

- GPU: Nvidia GeForce GTX 780 Ti 3 GB
- CPU: Intel Core i9-10850K (4 threads only)
- RAM: 16 GB DDR4-3200
- Tool: koboldcpp v1.125.1, CUDA backend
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
| Qwen 2.5 Coder 1.5B Instruct Q8 | 2048 | 1.99 | 980.87 | 3.20 | 31.25 | 5.19 | 29/29 | |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 4096 | 5.25 | 760.56 | 3.54 | 28.22 | 8.80 | 29/29 | |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 8192 | 13.73 | 589.28 | 4.24 | 23.61 | 17.97 | 29/29 | |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 16384 | 38.88 | 418.86 | 5.61 | 17.82 | 44.49 | 29/29 | |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 32768 | 123.97 | 263.51 | 16.11 | 6.21 | 140.08 | 25/29 | CPU offload |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 65536 | 435.19 | 150.36 | 53.23 | 1.88 | 488.42 | 18/29 | CPU offload |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 2048 | 4.15 | 468.95 | 5.36 | 18.66 | 9.51 | 37/37 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 4096 | 10.77 | 371.07 | 5.75 | 17.38 | 16.52 | 37/37 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 8192 | 27.32 | 296.16 | 6.55 | 15.28 | 33.87 | 37/37 | |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 16384 | 76.93 | 211.66 | 13.87 | 7.21 | 90.80 | 32/37 | CPU offload |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 32768 | 233.88 | 139.68 | 38.34 | 2.61 | 272.22 | 25/37 | CPU offload |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 2048 | 11.22 | 173.56 | 17.49 | 5.72 | 28.72 | 11/29 | CPU offload |