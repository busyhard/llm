# Chat LLMs on AMD Radeon HD 7870 2 GB

Benchmark results for running chat LLMs on AMD Radeon HD 7870 2 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, not an otherwise empty chat configured with the same context limit. Interactive chat is usually faster until its actual conversation history reaches a similar token count.

## Test Configuration

- GPU: AMD Radeon HD 7870 2 GB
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
| Qwen 2.5 1.5B Instruct Q8 | 4096 | 41.95 | 95.27 | 7.51 | 13.32 | 49.45 | 0/29 | CPU-only baseline |

### GPU-assisted results

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers/total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Gemma 3 1B Instruct Q8 | 4096 | 17.54 | 227.89 | 2.59 | 38.64 | 20.12 | 27/27 |  |
| Gemma 3 1B Instruct Q8 | 8192 | 41.71 | 193.99 | 2.68 | 37.26 | 44.4 | 27/27 |  |
| Gemma 3 1B Instruct Q8 | 16384 | 114.11 | 142.71 | 2.88 | 34.78 | 116.98 | 27/27 |  |
| Gemma 3 1B Instruct Q8 | 32768 | 360.17 | 90.7 | 3.25 | 30.76 | 363.42 | 27/27 |  |
| Qwen 2.5 1.5B Instruct Q8 | 4096 | 28.65 | 139.5 | 4.27 | 23.44 | 32.91 | 25/29 | CPU offload |
