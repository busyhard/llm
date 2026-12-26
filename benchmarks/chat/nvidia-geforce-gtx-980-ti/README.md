# Chat LLMs on Nvidia GeForce GTX 980 Ti 6 GB

Benchmark results for running chat LLMs on Nvidia GeForce GTX 980 Ti 6 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, not an otherwise empty chat configured with the same context limit. Interactive chat is usually faster until its actual conversation history reaches a similar token count.

## Test Configuration

- GPU: Nvidia GeForce GTX 980 Ti 6 GB
- CPU: Intel Core i9-10850K (4 threads only)
- RAM: 16 GB DDR4-3200
- Tool: koboldcpp v1.125.1, Vulkan backend
- Quantize KV cache: f16
- Parameters:
    - 4 threads
    - 512 batch size

### GPU-assisted results

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers/total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Gemma 3 4B Instruct Q4_K_M | 4096 | 6.24 | 640.59 | 3.57 | 28 | 9.81 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 8192 | 13.75 | 588.34 | 3.64 | 27.45 | 17.4 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 16384 | 29.74 | 547.58 | 3.78 | 26.45 | 33.52 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 32768 | 65.18 | 501.17 | 4.03 | 24.83 | 69.21 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 65536 | 149.51 | 437.68 | 4.5 | 22.23 | 154 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 131072 | 378.79 | 345.77 | 6 | 16.66 | 384.79 | 32/35 | CPU offload |
| Gemma 4 E4B Instruct Q4_K_M | 4096 | 4.96 | 805 | 4.03 | 24.83 | 8.99 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 8192 | 11.29 | 716.8 | 4.16 | 24.02 | 15.45 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 16384 | 26.45 | 615.7 | 4.43 | 22.59 | 30.88 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 32768 | 66.35 | 492.37 | 4.94 | 20.23 | 71.29 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 65536 | 183.99 | 355.65 | 5.96 | 16.78 | 189.95 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 131072 | 578.91 | 226.24 | 8.27 | 12.09 | 587.19 | 42/43 | CPU offload |
| Qwen 2.5 7B Instruct Q4_K_M | 4096 | 12.34 | 323.9 | 5.78 | 17.32 | 18.11 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 8192 | 28.68 | 282.12 | 6.5 | 15.38 | 35.19 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 16384 | 68.32 | 238.35 | 9.57 | 10.45 | 77.89 | 28/29 | CPU offload |
| Qwen 3 4B Instruct 2507 Q4_K_M | 4096 | 7.71 | 517.95 | 3.94 | 25.4 | 11.65 | 37/37 |  |
| Qwen 3 4B Instruct 2507 Q4_K_M | 8192 | 19.84 | 407.92 | 4.53 | 22.09 | 24.36 | 37/37 |  |
| Qwen 3 4B Instruct 2507 Q4_K_M | 16384 | 54.66 | 297.93 | 5.74 | 17.43 | 60.39 | 37/37 |  |
| Qwen 3 4B Instruct 2507 Q4_K_M | 32768 | 176.71 | 184.86 | 49.23 | 2.03 | 225.94 | 27/37 | CPU offload |
| Qwen 3 VL 8B Instruct Q4_K_M | 4096 | 13.19 | 302.86 | 6.5 | 15.38 | 19.7 | 36/37 | CPU offload |
| Meta Llama 3.1 8B Instruct Q4_K_M | 4096 | 12.97 | 308.05 | 5.67 | 17.62 | 18.65 | 33/33 |  |
