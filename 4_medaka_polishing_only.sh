#!/usr/bin/bash
#SBATCH --job-name=teo_medaka
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --cpus-per-task=32
#SBATCH --mem=128G
#SBATCH --time=100:00:00
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --mail-user=c.barnes@sund.ku.dk

set -eo pipefail
module load medaka/2.1.0

cd /projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses

medaka_consensus \
  -i shotgun_nonhost_tagged.fastq.gz \
  -d teosinte_flye/assembly.fasta \
  -o medaka_out \
  -t 32 \
  -m r1041_e82_400bps_sup_v4.3.0