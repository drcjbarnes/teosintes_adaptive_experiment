#!/usr/bin/bash
#SBATCH --partition=gpuqueue
#SBATCH --gres=gpu:1
#SBATCH --qos=normal
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=12:00:00
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --mail-user=c.barnes@sund.ku.dk

module purge
module load conda
eval "$(conda shell.bash hook)"
conda activate scgbinner

export LC_ALL=C.UTF-8
export LANG=C.UTF-8

set -euo pipefail

THREADS=16

ASSEMBLY="/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/medaka_out/consensus_min_2.5kbp.fasta"
BAMS_DIR="/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/mapped_reads"
OUTDIR="/projects/barleymicrobreed/data/brachy_data/6c_binning_SCGbinner"

mkdir -p "${OUTDIR}"

BAM_LIST=( "${BAMS_DIR}"/*.bam )

scgbinner -a "${ASSEMBLY}" -o "${OUTDIR}" -b "${BAM_LIST[*]}" -t "${THREADS}"

