# Image generation LLMs on Nvidia GeForce GTX 980 Ti 6 GB

Benchmark results for for running image generation LLMs on Nvidia GeForce GTX 980 Ti 6 GB VRAM. GPU-assisted runs keep the image model in VRAM; the text encoder runs on the CPU.

## Test Configuration

- GPU: Nvidia GeForce GTX 980 Ti 6 GB
- CPU: Intel Core i9-10850K (4 threads only)
- RAM: 16 GB DDR4-3200
- Tool: KoboldCpp v1.125.1, Vulkan backend
- Generation parameters:
  - Steps: 10
  - Text-encoder context: 8K
  - Text-encoder batch: 512
  - CPU threads: 4

## Results

### CPU-only baseline (512 × 512)

This reference run disables GPU acceleration and uses the same image size and step count as the GPU-assisted 512 × 512 run below.

| Model | Image size | End-to-end time (s) | Notes |
| --- | --- | ---: | --- |
| FLUX.2 klein 4B Q4 / Qwen3-4B-Q4_K_M | 512 × 512 | 600 | CPU-only baseline 4 threads |
| FLUX.2 klein 9B Q4 / Qwen3-4B-Q4_K_M | 512 × 512 | 213 | CPU-only baseline 20 threads |

### GPU-assisted results

| Model | Image size | End-to-end time (s) | Notes |
| --- | --- | ---: | --- |
| FLUX.2 klein 4B Q4 / Qwen3-4B-Q4_K_M | 512 × 512 | 27 | |
| FLUX.2 klein 4B Q4 / Qwen3-4B-Q4_K_M | 768 × 768 | 58 | |
| FLUX.2 klein 4B Q4 / Qwen3-4B-Q4_K_M | 1024 × 1024 | 108 | |
| FLUX.2 klein 9B Q4 / Qwen3-8B-Q4_K_M | 512 × 512 | 81 | |
| FLUX.2 klein 9B Q4 / Qwen3-8B-Q4_K_M | 768 × 768 | 140 | |
| FLUX.2 klein 9B Q4 / Qwen3-8B-Q4_K_M | 1024 × 1024 | 236 | |

> **Timing note:** End-to-end time is the elapsed time for the complete image-generation request.