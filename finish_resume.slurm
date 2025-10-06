#!/bin/bash
#SBATCH --job-name=gpt2_finish
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=32
#SBATCH --time=07:00:00
#SBATCH --mem=128GB
#SBATCH --partition=gpu
#SBATCH --gres=gpu:a100:1
#SBATCH --output=gpt2_finish.%j.log
#SBATCH --signal=B:USR1@600   # 10 min pre-timeout signal


./train_gpt2cu \
  -i "dev/data/fineweb10B/fineweb_train_*.bin" \
  -j "dev/data/fineweb10B/fineweb_val_*.bin" \
  -o log124M -e "d12" \
  -b 32 -t 1024 -d 524288 \
  -r 0 -z 1\
  -c 0.1 -l 0.0006 -q 0.0 -u 700 \
  -n 5000 -v 250 -s 0 -h 1 \
  -y 1
