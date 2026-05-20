# Environment

## Hardware
- GPU: NVIDIA GeForce RTX 5090
- GPU Memory: 31.36 GiB
- CPU: Xeon(R) Platinum 8470Q
- RAM: 90 GB

## Software
Sun May 17 20:33:20 2026       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 580.95.05              Driver Version: 580.95.05      CUDA Version: 13.0     |
+-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 5090        On  |   00000000:C8:00.0 Off |                  N/A |
| 40%   29C    P8             10W /  575W |       0MiB /  32607MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+

## Python / PyTorch
Python environment: /root/autodl-tmp/envs/torchtitan
torch: 2.13.0.dev20260515+cu130
cuda runtime: 13.0
cuda available: True
gpu: NVIDIA GeForce RTX 5090
capability: (12, 0)
bf16 supported: True
