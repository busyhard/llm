# Coding LLMs on Nvidia TITAN Xp 12 GB

Benchmark results for running coding LLMs on Nvidia TITAN Xp 12 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, such as when a coding request includes large files or repository context. Short coding prompts will usually generate faster until their active context reaches a similar token count.

## Test Configuration

- GPU: Nvidia TITAN Xp 12 GB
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
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 164.75 | 24.26 | 21.12 | 4.73 | 185.87 | 0/29 | CPU-only baseline 4 threads |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 65.62 | 60.90 | 16.69 | 5.99 | 82.32 | 0/29 | CPU-only baseline 20 threads |

### GPU-assisted results

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers/total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 2048 | 1.42 | 1372.8 | 2.42 | 41.29 | 3.84 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 4096 | 3.5 | 1141.39 | 2.63 | 38.02 | 6.13 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 8192 | 8.65 | 935.49 | 3.01 | 33.27 | 11.66 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 16384 | 22.58 | 721.11 | 3.76 | 26.62 | 26.34 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 32768 | 65.22 | 500.85 | 5.32 | 18.81 | 70.54 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 65536 | 209.79 | 311.91 | 8.62 | 11.6 | 218.41 | 29/29 |  |
| Qwen 2.5 Coder 7B Instruct Q4_K_M | 131072 | 743.81 | 176.08 | 15.8 | 6.33 | 759.62 | 29/29 |  |
| Qwen 2.5 Coder 14B Instruct Q4_K_M | 2048 | 3.09 | 629.81 | 4.52 | 22.13 | 7.61 | 49/49 |  |
| Qwen 2.5 Coder 14B Instruct Q4_K_M | 4096 | 7.69 | 519.77 | 4.95 | 20.19 | 12.64 | 49/49 |  |
| Qwen 2.5 Coder 14B Instruct Q4_K_M | 8192 | 19.12 | 423.16 | 5.8 | 17.23 | 24.93 | 49/49 |  |
| Qwen 2.5 Coder 14B Instruct Q4_K_M | 16384 | 51.09 | 318.7 | 7.5 | 13.34 | 58.59 | 49/49 |  |
