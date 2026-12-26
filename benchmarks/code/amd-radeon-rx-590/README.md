# Coding LLMs on AMD Radeon RX 590 8 GB

Benchmark results for running coding LLMs on AMD Radeon RX 590 8 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, such as when a coding request includes large files or repository context. Short coding prompts will usually generate faster until their active context reaches a similar token count.

## Test Configuration

- GPU: AMD Radeon RX 590 8 GB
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
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 2048 | 5.85 | 332.71 | 3.67 | 27.26 | 9.52 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 4096 | 13.55 | 294.84 | 3.81 | 26.23 | 17.37 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 8192 | 34.54 | 234.26 | 4.13 | 24.2 | 38.68 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 16384 | 101.51 | 160.42 | 4.77 | 20.96 | 106.28 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 32768 | 337.19 | 96.88 | 5.93 | 16.87 | 343.12 | 37/37 |  |
| Qwen 2.5 Coder 3B Instruct Q4_K_M | 65536 | 1207.81 | 54.18 | 8.18 | 12.23 | 1215.99 | 37/37 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 2048 | 11.63 | 167.47 | 4.57 | 21.87 | 16.2 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 25.66 | 155.76 | 4.85 | 20.63 | 30.5 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 8192 | 60.91 | 132.85 | 5.35 | 18.71 | 66.26 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 16384 | 161.63 | 100.75 | 6.22 | 16.08 | 167.85 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 32768 | 488.98 | 66.81 | 7.88 | 12.69 | 496.86 | 29/29 |  |
