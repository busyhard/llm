# Chat LLMs on AMD Radeon RX 590 8 GB

Benchmark results for running chat LLMs on AMD Radeon RX 590 8 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, not an otherwise empty chat configured with the same context limit. Interactive chat is usually faster until its actual conversation history reaches a similar token count.

## Test Configuration

- GPU: AMD Radeon RX 590 8 GB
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
| Gemma 3 4B Instruct Q4_K_M | 4096 | 27.85 | 143.48 | 4.96 | 20.17 | 32.81 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 8192 | 65.58 | 123.39 | 5.05 | 19.8 | 70.63 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 16384 | 170.86 | 95.3 | 5.24 | 19.09 | 176.1 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 32768 | 492.75 | 66.3 | 5.5 | 18.17 | 498.26 | 35/35 |  |
| Gemma 3 4B Instruct Q4_K_M | 65536 | 1559.72 | 41.95 | 6.23 | 16.05 | 1565.95 | 35/35 |  |
| Gemma 4 E4B Instruct Q4_K_M | 4096 | 20.94 | 190.82 | 6.57 | 15.21 | 27.51 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 8192 | 58.35 | 138.67 | 6.81 | 14.69 | 65.16 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 16384 | 186.58 | 87.28 | 7.28 | 13.74 | 193.86 | 43/43 |  |
| Gemma 4 E4B Instruct Q4_K_M | 32768 | 661.67 | 49.37 | 8.14 | 12.28 | 669.81 | 43/43 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 4096 | 26.29 | 152.02 | 4.84 | 20.66 | 31.13 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 8192 | 60.93 | 132.81 | 5.33 | 18.77 | 66.26 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 16384 | 161.25 | 100.98 | 6.22 | 16.08 | 167.47 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 32768 | 488.98 | 66.81 | 7.91 | 12.65 | 496.89 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 65536 | 1680.77 | 38.93 | 33.6 | 2.98 | 1714.37 | 26/29 | CPU offload |
| Qwen 3 4B Instruct 2507 Q4_K_M | 4096 | 19.42 | 205.82 | 5.43 | 18.41 | 24.85 | 37/37 |  |
| Qwen 3 4B Instruct 2507 Q4_K_M | 8192 | 52.98 | 152.74 | 6.53 | 15.31 | 59.51 | 37/37 |  |
| Qwen 3 4B Instruct 2507 Q4_K_M | 16384 | 165.65 | 98.3 | 8.83 | 11.33 | 174.47 | 37/37 |  |
| Qwen 3 4B Instruct 2507 Q4_K_M | 32768 | 590.71 | 55.3 | 16.74 | 5.97 | 607.44 | 36/37 | CPU offload |
| Qwen 3 VL 8B Instruct Q4_K_M | 4096 | 29.6 | 134.99 | 6.26 | 15.98 | 35.86 | 37/37 |  |
| Qwen 3 VL 8B Instruct Q4_K_M | 8192 | 73.32 | 110.36 | 7.37 | 13.57 | 80.69 | 37/37 |  |
| Qwen 3 VL 8B Instruct Q4_K_M | 16384 | 207.17 | 78.6 | 9.67 | 10.34 | 216.84 | 37/37 |  |
| Qwen 3 VL 8B Instruct Q4_K_M | 32768 | 688.82 | 47.43 | 57.19 | 1.75 | 746.01 | 26/37 | CPU offload |
| Meta Llama 3.1 8B Instruct Q4_K_M | 4096 | 28.59 | 139.76 | 5.58 | 17.93 | 34.17 | 33/33 |  |
| Meta Llama 3.1 8B Instruct Q4_K_M | 8192 | 69.79 | 115.95 | 6.48 | 15.42 | 76.27 | 33/33 |  |
| Meta Llama 3.1 8B Instruct Q4_K_M | 16384 | 193.99 | 83.94 | 8.52 | 11.74 | 202.5 | 33/33 |  |
| Meta Llama 3.1 8B Instruct Q4_K_M | 32768 | 625.75 | 52.21 | 39.65 | 2.52 | 665.4 | 26/33 | CPU offload |
