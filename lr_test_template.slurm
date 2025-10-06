#!/bin/bash
#SBATCH --job-name=lr_test_LR_VALUE
#SBATCH --nodes=1
#SBATCH --cpus-per-task=32
#SBATCH --time=01:00:00
#SBATCH --mem=128GB
#SBATCH --partition=gpu
#SBATCH --gres=gpu:a100:1
#SBATCH --output=lr_test_LR_VALUE.%j.log


./train_gpt2cu \
    -i "dev/data/fineweb10B/fineweb_train_*.bin" \
    -j "dev/data/fineweb10B/fineweb_val_*.bin" \
    -o log_lr_LR_VALUE \
    -e "d12" \
    -b 32 -t 1024 -d 524288 \
    -r 1 -z 0 \
    -c 0.1 -l LR_VALUE -q 0.0 -u 700 \
    -x 1000 \
    -n 5000 -v 250 -s 0 -h 0
