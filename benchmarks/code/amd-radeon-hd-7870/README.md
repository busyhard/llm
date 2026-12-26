# Coding LLMs on AMD Radeon HD 7870 2 GB

Benchmark results for running coding LLMs on AMD Radeon HD 7870 2 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, such as when a coding request includes large files or repository context. Short coding prompts will usually generate faster until their active context reaches a similar token count.

## Test Configuration

- GPU: AMD Radeon HD 7870 2 GB
- CPU: Intel Core i9-10850K (4 threads only)
- RAM: 16 GB DDR4-3200
- Tool: koboldcpp v1.125.1, Vulkan
- Quantize KV cache: f16
- Parameters:
    - 4 threads
    - 512 batch size

## Results

### GPU-assisted results

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers/total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 2048 | 11.21 | 173.84 | 3.42 | 29.24 | 14.63 | 26/29 | CPU offload |
| Qwen 2.5 Coder 1.5B Instruct Q8 | 4096 | 28.04 | 142.51 | 4.29 | 23.33 | 32.33 | 25/29 | CPU offload |
