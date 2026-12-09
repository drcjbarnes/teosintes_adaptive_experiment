#!/usr/bin/bash
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --cpus-per-task=16
#SBATCH --mem=192G
#SBATCH --time=96:00:00
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=c.barnes@sund.ku.dk

module purge
module load semibin/2.2.1

export LC_ALL=C.UTF-8
export LANG=C.UTF-8

set -euo pipefail

THREADS=16

ASSEMBLY="/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/medaka_out/consensus_min_2.5kbp.fasta"
BAMS_DIR="/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/mapped_reads"
OUTDIR="/projects/barleymicrobreed/data/brachy_data/6a_binning_semibin2"

mkdir -p "${OUTDIR}"

# Expand the BAM list properly in the shell
BAM_LIST=( "${BAMS_DIR}"/*.bam )

SemiBin2 single_easy_bin \
    --input-fasta "${ASSEMBLY}" \
    --input-bam "${BAM_LIST[@]}" \
    --output "${OUTDIR}" \
    --threads "${THREADS}" \
    --sequencing-type long_read \
    --engine cpu \
    2>&1 | tee "${OUTDIR}/semibin2_run.log"