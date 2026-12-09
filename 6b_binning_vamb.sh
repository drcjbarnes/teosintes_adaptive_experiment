#!/usr/bin/bash
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --cpus-per-task=16
#SBATCH --mem=128G
#SBATCH --time=80:00:00
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=c.barnes@sund.ku.dk


module load vamb/

vamb bin default \
  --outdir /projects/barleymicrobreed/data/brachy_data/6b_binning_semibin2 \
  --fasta /projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/medaka_out/consensus_min_2.5kbp.fasta \
  --bamdir /projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/mapped_reads \
  --minfasta 200000
