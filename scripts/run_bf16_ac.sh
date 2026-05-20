#!/bin/bash
cd /root/autodl-tmp/torchtitan
CUDA_VISIBLE_DEVICES=0 NGPU=1 MODULE=llama3 CONFIG=llama3_debugmodel ./run_train.sh \
  --training.steps 100 \
  --training.dtype bfloat16 \
  --activation-checkpoint.mode selective \
  2>&1 | tee /root/autodl-tmp/torchtitan_logs/bf16_ac.log
