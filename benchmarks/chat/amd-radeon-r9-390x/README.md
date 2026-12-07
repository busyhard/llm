# Chat LLMs on AMD Radeon R9 390X 8 GB

Benchmark results for running chat LLMs on AMD Radeon R9 390X 8 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, not an otherwise empty chat configured with the same context limit. Interactive chat is usually faster until its actual conversation history reaches a similar token count.

## Test Configuration

- GPU: AMD Radeon R9 390X 8 GB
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
| Qwen 2.5 7B Instruct Q4_K_M | 4096 | 164.42 | 24.3 | 20.91 | 4.78 | 185.33 | 0/29 | CPU-only baseline 4 threads |
| Qwen 3 4B Instruct Q4_K_M | 4096 | 103.27 | 38.69 | 21.38 | 4.68 | 124.65 | 0/37 | CPU-only baseline 4 threads |
| Qwen 3 VL 8B Instruct Q4_K_M | 4096 | 180.31 | 22.16 | 27.73 | 3.61 | 208.04 | 0/37 | CPU-only baseline 4 threads |
| Meta Llama 3.1 8B Instruct Q4_K_M | 4096 | 180.28 | 22.17 | 25.79 | 3.88 | 206.07 | 0/33 | CPU-only baseline 4 threads |
| Gemma 3 4B Instruct Q4_K_M | 4096 | 32.38 | 123.41 | 9.75 | 10.26 | 42.13 | 0/35 | CPU-only baseline 20 threads |
| Gemma 4 E4B Instruct Q4_K_M | 4096 | 24.94 | 160.22 | 10.95 | 9.13 | 35.89 | 0/43 | CPU-only baseline 20 threads |
| Qwen 2.5 7B Instruct Q4_K_M | 4096 | 64.08 | 62.36 | 17.12 | 5.84 | 81.20 | 0/29 | CPU-only baseline 20 threads |
| Qwen 3 4B Instruct Q4_K_M | 4096 | 42.38 | 94.29 | 14.94 | 6.69 | 57.32 | 0/37 | CPU-only baseline 20 threads |
| Qwen 3 VL 8B Instruct Q4_K_M | 4096 | 71.98 | 55.51 | 27.57 | 3.63 | 99.55 | 0/37 | CPU-only baseline 20 threads |
| Meta Llama 3.1 8B Instruct Q4_K_M | 4096 | 70.31 | 56.83 | 20.27 | 4.93 | 90.58 | 0/33 | CPU-only baseline 20 threads |

### GPU-assisted results

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers/total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Gemma 3 4B Instruct Q4_K_M | 4096 | 13.24 | 301.7 | 3.44 | 29.06 | 16.69 | 35/35 | |
| Gemma 3 4B Instruct Q4_K_M | 8192 | 26.59 | 304.32 | 3.45 | 28.99 | 30.04 | 35/35 | |
| Gemma 3 4B Instruct Q4_K_M | 16384 | 55.15 | 295.29 | 3.73 | 26.82 | 58.88 | 35/35 | |
| Gemma 3 4B Instruct Q4_K_M | 32768 | 117.02 | 279.18 | 4.17 | 24 | 121.18 | 35/35 | |
| Gemma 3 4B Instruct Q4_K_M | 65536 | 259.25 | 252.4 | 6.24 | 16.02 | 265.5 | 35/35 | |
| Gemma 3 4B Instruct Q4_K_M | 131072 | 704.61 | 185.88 | 37.3 | 2.68 | 741.9 | 33/35 | |
| Gemma 4 E4B Instruct Q4_K_M | 4096 | 19.38 | 206.15 | 5.42 | 18.46 | 24.80 | 43/43 | |
| Gemma 4 E4B Instruct Q4_K_M | 8192 | 46.36 | 174.53 | 5.74 | 17.43 | 52.10 | 43/43 | |
| Gemma 4 E4B Instruct Q4_K_M | 16384 | 127.79 | 127.43 | 6.34 | 15.77 | 134.13 | 43/43 | |
| Gemma 4 E4B Instruct Q4_K_M | 32768 | 422.45 | 77.33 | 7.48 | 13.37 | 429.93 | 43/43 | 256 batch size |
| Qwen 2.5 7B Instruct Q4_K_M | 4096 | 65.74 | 60.78 | 4.62 | 21.63 | 70.36 | 29/29 | |
| Qwen 2.5 7B Instruct Q4_K_M | 8192 | 218.09 | 37.1 | 4.94 | 20.26 | 223.03 | 29/29 | |
| Qwen 2.5 7B Instruct Q4_K_M | 16384 | 789.67 | 20.62 | 6 | 16.66 | 795.68 | 29/29 | |
| Qwen 2.5 7B Instruct Q4_K_M | 32768 | 3028.49 | 10.79 | 8.11 | 12.32 | 3036.6 | 29/29 | 256 batch size |
| Qwen 3 4B Instruct Q4_K_M | 4096 | 75.22 | 53.12 | 4.25 | 23.55 | 79.47 | 37/37 | |
| Qwen 3 4B Instruct Q4_K_M | 8192 | 280.12 | 28.89 | 5.64 | 17.72 | 285.76 | 37/37 | |
| Qwen 3 4B Instruct Q4_K_M | 16384 | 1079.36 | 15.09 | 8.28 | 12.08 | 1087.64 | 37/37 | |
| Qwen 3 4B Instruct Q4_K_M | 32768 | 4280.27 | 7.63 | 13.68 | 7.31 | 4293.94 | 37/37 | 256 batch size |
| Qwen 3 VL 8B Instruct Q4_K_M | 4096 | 86.71 | 46.09 | 5.31 | 18.84 | 92.02 | 37/37 | |
| Qwen 3 VL 8B Instruct Q4_K_M | 8192 | 302.92 | 26.71 | 6.68 | 14.97 | 309.6 | 37/37 | |
| Qwen 3 VL 8B Instruct Q4_K_M | 16384 | 1126.14 | 14.46 | 9.33 | 10.72 | 1135.47 | 37/37 | |
| Qwen 3 VL 8B Instruct Q4_K_M | 32768 | 4406.75 | 7.41 | 55.79 | 1.79 | 4462.54 | 28/37 | 256 batch size |
| Meta Llama 3.1 8B Instruct Q4_K_M | 4096 | 79.6 | 50.2 | 4.92 | 20.32 | 84.52 | 33/33 | |
| Meta Llama 3.1 8B Instruct Q4_K_M | 8192 | 274.52 | 29.48 | 6.13 | 16.31 | 280.65 | 33/33 | |
| Meta Llama 3.1 8B Instruct Q4_K_M | 16384 | 1013.79 | 16.06 | 10.64 | 9.39 | 1024.44 | 32/33 | |
| Meta Llama 3.1 8B Instruct Q4_K_M | 32768 | 3931.39 | 8.31 | 35.93 | 2.78 | 3967.32 | 28/33 | 256 batch size |