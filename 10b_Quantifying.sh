#!/usr/bin/bash
#SBATCH --partition=cpuqueue
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=01:00:00

set -euo pipefail
module load coverm/0.7.0

D=/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses

coverm genome \
  --bam-files ${D}/MAG_bam_files/*.bam \
  --genome-fasta-directory ${D}/drep_99/dereplicated_genomes/ -x fa \
  --methods relative_abundance \
  --min-read-aligned-percent 75 \
  --min-read-percent-identity 88 \
  --min-covered-fraction 0 \
  --threads 8 \
  --output-file ${D}/MAG_abundance_teosinte.tsv