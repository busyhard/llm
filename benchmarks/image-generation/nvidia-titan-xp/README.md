# Image generation LLMs on Nvidia TITAN Xp 12 GB

Benchmark results for for running image generation LLMs on Nvidia TITAN Xp 12 GB VRAM. GPU-assisted runs keep the image model in VRAM; the text encoder runs on the CPU.

## Test Configuration

- GPU: Nvidia TITAN Xp 12 GB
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
| FLUX.2 klein 9B Q4 / Qwen3-4B-Q4_K_M | 512 × 512 | 213 | CPU-only baseline 20 threads |

### GPU-assisted results

| Model | Image size | End-to-end time (s) | Notes |
| --- | --- | ---: | --- |
| FLUX.2 klein 9B Q4 / Qwen3-8B-Q4_K_M | 512 × 512 | 15 | |
| FLUX.2 klein 9B Q4 / Qwen3-8B-Q4_K_M | 768 × 768 | 35 | |
| FLUX.2 klein 9B Q4 / Qwen3-8B-Q4_K_M | 1024 × 1024 | 66 | |

> **Timing note:** End-to-end time is the elapsed time for the complete image-generation request.