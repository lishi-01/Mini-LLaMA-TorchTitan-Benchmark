# Mini-LLaMA Pretraining Benchmark with TorchTitan on RTX 5090

## 1. Project Overview

This project builds a minimal LLaMA-style pretraining benchmark using PyTorch TorchTitan on a single NVIDIA GeForce RTX 5090 GPU. The goal is to validate the end-to-end pretraining workflow, including environment setup, model initialization, dataset loading, training, metric logging, and efficiency comparison under different precision and memory optimization strategies.

## 2. Environment

- GPU: NVIDIA GeForce RTX 5090
- GPU Memory: 31.36 GiB
- Driver Version: 580.95.05
- CUDA Version: 13.0
- Python Environment: `/root/autodl-tmp/envs/torchtitan`
- PyTorch: `2.13.0.dev20260515+cu130`
- TorchTitan: `0.2.2`
- BF16 Supported: True

## 3. Model and Training Setup

- Framework: PyTorch TorchTitan
- Model: `llama3_debugmodel`
- Parameters: 6,163,712
- Dataset: `c4_test`
- Sequence Length: 2048
- Local Batch Size: 8
- Training Steps: 100
- GPU Count: 1

## 4. Benchmark Results

| Experiment | Precision | Activation Checkpointing | Steps | Final Loss | Peak Memory | Tokens/sec | TFLOPS | MFU | Status |
|---|---|---|---:|---:|---:|---:|---:|---:|---|
| FP32 baseline | float32 | none | 100 | 2.73503 | 1.24 GiB | 139,262 | 9.97 | 3.20% | success |
| BF16 | bfloat16 | none | 100 | 2.73542 | 1.20 GiB | 151,173 | 10.82 | 3.47% | success |
| BF16 + AC | bfloat16 | selective | 100 | 2.73429 | 0.70 GiB | 94,983 | 6.80 | 2.18% | success |

## 5. Analysis

Compared with the FP32 baseline, BF16 achieved slightly higher throughput while maintaining nearly identical final loss. Selective activation checkpointing significantly reduced peak GPU memory usage from 1.20 GiB to 0.70 GiB, but introduced recomputation overhead and reduced throughput. These results demonstrate the trade-off between memory efficiency and training speed in low-resource LLaMA-style pretraining.

## 6. Reproduction Scripts

```bash
/root/autodl-tmp/torchtitan_scripts/run_fp32.sh
/root/autodl-tmp/torchtitan_scripts/run_bf16.sh
/root/autodl-tmp/torchtitan_scripts/run_bf16_ac.sh






```

## 7. Output Files

```bash
/root/autodl-tmp/torchtitan_logs/fp32_baseline.log
/root/autodl-tmp/torchtitan_logs/bf16.log
/root/autodl-tmp/torchtitan_logs/bf16_ac.log
/root/autodl-tmp/torchtitan_results/benchmark_table.csv
/root/autodl-tmp/torchtitan_results/environment.md
```
