#!/bin/bash
#SBATCH --job-name=eval_hellaswag
#SBATCH --nodes=1
#SBATCH --cpus-per-task=32
#SBATCH --time=00:30:00
#SBATCH --mem=128GB
#SBATCH --partition=gpu
#SBATCH --gres=gpu:a100:1
#SBATCH --output=eval_hellaswag.%j.log


./train_gpt2cu \
    -i "dev/data/fineweb10B/fineweb_train_*.bin" \
    -j "dev/data/fineweb10B/fineweb_val_*.bin" \
    -e log124M_run2/model_00015000.bin \
    -o eval_output \
    -b 32 -t 1024 \
    -x 1 \
    -h 1
