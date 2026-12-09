#!/usr/bin/bash
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --cpus-per-task=32
#SBATCH --mem=200G
#SBATCH --time=72:00:00
#SBATCH --mail-type END,FAIL
#SBATCH --mail-user c.barnes@sund.ku.dk

# Load conda first (adjust path if needed)
source ~/.bashrc
conda activate flye-env

# Confirm tools are available
which flye
which minimap2

flye --meta --nano-hq non_host_fastqs/*.fastq.gz -o teosinte_flye -t 32
