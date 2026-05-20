#!/bin/bash
cd /root/autodl-tmp/torchtitan
CUDA_VISIBLE_DEVICES=0 NGPU=1 MODULE=llama3 CONFIG=llama3_debugmodel ./run_train.sh \
  --training.steps 100 \
  --training.dtype float32 \
  --activation-checkpoint.mode none \
  2>&1 | tee /root/autodl-tmp/torchtitan_logs/fp32_baseline.log
