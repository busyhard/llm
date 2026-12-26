# Chat LLMs on AMD Radeon RX 480 8 GB

Benchmark results for running chat LLMs on AMD Radeon RX 480 8 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, not an otherwise empty chat configured with the same context limit. Interactive chat is usually faster until its actual conversation history reaches a similar token count.

## Test Configuration

- GPU: AMD Radeon RX 480 8 GB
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
| Gemma 3 4B Instruct Q4_K_M | 4096 | 32.38 | 123.41 | 9.75 | 10.26 | 42.13 | 0/35 | CPU-only baseline 20 threads |
| Gemma 4 E4B Instruct Q4_K_M | 4096 | 24.94 | 160.22 | 10.95 | 9.13 | 35.89 | 0/43 | CPU-only baseline 20 threads |

### GPU-assisted results

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers/total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Gemma 3 4B Instruct Q4_K_M | 4096 | 29.84 | 133.91 | 5.85 | 17.1 | 35.69 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 4096 | 28.98 | 137.89 | 5.83 | 17.14 | 34.81 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 8192 | 69.44 | 116.53 | 5.95 | 16.81 | 75.39 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 16384 | 177.85 | 91.56 | 6.15 | 16.26 | 184 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 32768 | 504.19 | 64.79 | 6.48 | 15.43 | 510.67 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 65536 | 1560.59 | 41.93 | 7.18 | 13.92 | 1567.78 | 35/35 |  |
| Gemma 4 E4B Instruct Q4_K_M | 4096 | 22.6 | 176.85 | 8.11 | 12.33 | 30.71 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 8192 | 61.66 | 131.24 | 8.47 | 11.81 | 70.13 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 16384 | 193.63 | 84.1 | 9.02 | 11.09 | 202.65 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 32768 | 677.79 | 48.2 | 10.14 | 9.86 | 687.93 | 43/43 |  |
