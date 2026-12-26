# Chat LLMs on Nvidia TITAN Xp 12 GB

Benchmark results for running chat LLMs on Nvidia TITAN Xp 12 GB VRAM. For each context size, GPU layers were adjusted to maximize available VRAM usage while avoiding out-of-memory errors. Results therefore represent the best practical configuration for this GPU, rather than a fixed layer-offload comparison.

> **Benchmark context:** Each run populates the selected context length before measuring generation. Generation speed therefore reflects a fully active context of the listed size, not an otherwise empty chat configured with the same context limit. Interactive chat is usually faster until its actual conversation history reaches a similar token count.

## Test Configuration

- GPU: Nvidia TITAN Xp 12 GB
- CPU: Intel Core i9-10850K (4 threads only)
- RAM: 16 GB DDR4-3200
- Tool: koboldcpp v1.125.1, Vulkan backend
- Quantize KV cache: f16
- Parameters:
    - 4 threads
    - 512 batch size

## Results

### CPU-only baseline 4 threads (4K context)

This reference run uses the same 4K context, batch size, thread count, model, and KV-cache quantization as the GPU-assisted runs below. All model layers are processed on the CPU.

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers / total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Qwen 2.5 7B Instruct Q4_K_M | 4096 | 164.42 | 24.3 | 20.91 | 4.78 | 185.33 | 0/29 | CPU-only baseline 4 threads |
| Qwen 3 VL 8B Instruct Q4_K_M | 4096 | 180.31 | 22.16 | 27.73 | 3.61 | 208.04 | 0/37 | CPU-only baseline 4 threads |
| Meta Llama 3.1 8B Instruct Q4_K_M | 4096 | 180.28 | 22.17 | 25.79 | 3.88 | 206.07 | 0/33 | CPU-only baseline 4 threads |
| Qwen 2.5 7B Instruct Q4_K_M | 4096 | 64.08 | 62.36 | 17.12 | 5.84 | 81.20 | 0/29 | CPU-only baseline 20 threads |
| Qwen 3 VL 8B Instruct Q4_K_M | 4096 | 71.98 | 55.51 | 27.57 | 3.63 | 99.55 | 0/37 | CPU-only baseline 20 threads |
| Meta Llama 3.1 8B Instruct Q4_K_M | 4096 | 70.31 | 56.83 | 20.27 | 4.93 | 90.58 | 0/33 | CPU-only baseline 20 threads |

### GPU-assisted results

| Model | Context | Processing time (s) | Processing (tokens/s) | Generation time (s) | Generation (tokens/s) | Total time (s) | GPU layers/total | Notes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Qwen 2.5 7B Instruct Q4_K_M | 4096 | 3.5 | 1143.02 | 2.55 | 39.29 | 6.04 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 8192 | 8.6 | 941.15 | 2.93 | 34.15 | 11.53 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 16384 | 22.51 | 723.32 | 3.76 | 26.57 | 26.28 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 32768 | 65.13 | 501.57 | 5.32 | 18.81 | 70.45 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 65536 | 209.77 | 311.94 | 8.59 | 11.63 | 218.37 | 29/29 |  |
| Qwen 2.5 7B Instruct Q4_K_M | 131072 | 778.63 | 168.21 | 15.95 | 6.27 | 794.57 | 29/29 |  |
| Qwen 3 VL 8B Instruct Q4_K_M | 4096 | 4 | 998.75 | 2.69 | 37.2 | 6.69 | 37/37 |  |
| Qwen 3 VL 8B Instruct Q4_K_M | 8192 | 10.26 | 788.62 | 3 | 33.28 | 13.27 | 37/37 |  |
| Qwen 3 VL 8B Instruct Q4_K_M | 16384 | 28.23 | 576.81 | 3.65 | 27.38 | 31.88 | 37/37 |  |
| Qwen 3 VL 8B Instruct Q4_K_M | 32768 | 85.95 | 380.08 | 4.93 | 20.29 | 90.88 | 37/37 |  |
| Qwen 3 VL 8B Instruct Q4_K_M | 65536 | 307.88 | 212.54 | 67.23 | 1.49 | 375.12 | 30/37 | CPU offload |
| Meta Llama 3.1 8B Instruct Q4_K_M | 4096 | 3.87 | 1032.83 | 2.53 | 39.48 | 6.4 | 33/33 |  |
| Meta Llama 3.1 8B Instruct Q4_K_M | 8192 | 9.8 | 825.8 | 2.82 | 35.41 | 12.62 | 33/33 |  |
| Meta Llama 3.1 8B Instruct Q4_K_M | 16384 | 26.58 | 612.64 | 3.4 | 29.39 | 29.98 | 33/33 |  |
| Meta Llama 3.1 8B Instruct Q4_K_M | 32768 | 79.51 | 410.89 | 4.54 | 22.01 | 84.05 | 33/33 |  |
| Meta Llama 3.1 8B Instruct Q4_K_M | 65536 | 274.47 | 238.41 | 41.21 | 2.43 | 315.68 | 29/33 | CPU offload |
| DeepSeek R1 Distill Qwen 7B Q4_K_M | 4096 | 3.52 | 1136.2 | 2.63 | 38.04 | 6.15 | 29/29 |  |
| DeepSeek R1 Distill Qwen 7B Q4_K_M | 8192 | 8.66 | 933.98 | 3.01 | 33.23 | 11.67 | 29/29 |  |
| DeepSeek R1 Distill Qwen 7B Q4_K_M | 16384 | 22.65 | 718.81 | 3.77 | 26.52 | 26.42 | 29/29 |  |
| DeepSeek R1 Distill Qwen 7B Q4_K_M | 32768 | 65.35 | 499.93 | 5.33 | 18.74 | 70.68 | 29/29 |  |
| DeepSeek R1 Distill Qwen 7B Q4_K_M | 65536 | 209.65 | 312.12 | 8.62 | 11.61 | 218.26 | 29/29 |  |
| DeepSeek R1 Distill Qwen 7B Q4_K_M | 131072 | 776.24 | 168.73 | 15.88 | 6.3 | 792.12 | 29/29 |  |
| Qwen 3.5 9B Q4_K_M | 4096 | 4.11 | 971.79 | 2.39 | 41.77 | 6.51 | 33/33 |  |
| Qwen 3.5 9B Q4_K_M | 8192 | 8.84 | 915.38 | 2.48 | 40.34 | 11.32 | 33/33 |  |
| Qwen 3.5 9B Q4_K_M | 16384 | 19.71 | 826.31 | 2.65 | 37.71 | 22.36 | 33/33 |  |
| Qwen 3.5 9B Q4_K_M | 32768 | 47.42 | 688.86 | 2.99 | 33.5 | 50.41 | 33/33 |  |
| Qwen 3.5 9B Q4_K_M | 65536 | 125.49 | 521.46 | 3.72 | 26.85 | 129.21 | 33/33 |  |
| Qwen 3.5 9B Q4_K_M | 131072 | 371.99 | 352.09 | 6.5 | 15.38 | 378.49 | 33/33 |  |
| Gemma 4 12B Instruct Q4_K_M | 4096 | 6.62 | 603.84 | 4.42 | 22.61 | 11.04 | 49/49 |  |
| Gemma 4 12B Instruct Q4_K_M | 8192 | 15.78 | 512.8 | 4.64 | 21.55 | 20.42 | 49/49 |  |
| Gemma 4 12B Instruct Q4_K_M | 16384 | 39 | 417.58 | 5.06 | 19.77 | 44.06 | 49/49 |  |
| Gemma 4 12B Instruct Q4_K_M | 32768 | 105.06 | 310.94 | 5.87 | 17.03 | 110.94 | 49/49 |  |
| Gemma 4 12B Instruct Q4_K_M | 65536 | 312 | 209.73 | 7.47 | 13.39 | 319.47 | 49/49 |  |
| Gemma 4 12B Instruct Q4_K_M | 131072 | 1022.37 | 128.11 | 10.62 | 9.41 | 1032.99 | 49/49 |  |
| Qwen 3 30B-A3B Instruct 2507 Q4_K_M | 4096 | 4.06 | 984.96 | 3 | 33.31 | 7.06 | 27/49 | MoE AutoFit CPU offload |
| Qwen 3 30B-A3B Instruct 2507 Q4_K_M | 8192 | 10.65 | 759.46 | 3.3 | 30.26 | 13.96 | 25/49 | MoE AutoFit CPU offload |
| Qwen 3 30B-A3B Instruct 2507 Q4_K_M | 16384 | 30.63 | 531.64 | 3.68 | 27.2 | 34.31 | 21/49 | MoE AutoFit CPU offload |
| Qwen 3 30B-A3B Instruct 2507 Q4_K_M | 32768 | 99.15 | 329.48 | 4.44 | 22.54 | 103.59 | 14/49 | MoE AutoFit CPU offload |
| Qwen 3 30B-A3B Instruct 2507 Q4_K_M | 65536 | 350.94 | 186.46 | 5.89 | 16.97 | 356.84 | 4/49 | MoE AutoFit CPU offload |
