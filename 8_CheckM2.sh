#!/usr/bin/bash
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --cpus-per-task=16
#SBATCH --mem=32G
#SBATCH --time=01:00:00
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=c.barnes@sund.ku.dk

module purge
module load checkm2

BIN_DIR="/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/dastools_bins"
OUTDIR="/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/combined_checkm2"

mkdir -p "$OUTDIR"

checkm2 predict --threads 16 --input "$BIN_DIR" --output-directory "$OUTDIR" -x fa --force --database_path /datasets/globe_databases/checkm2/20250215/CheckM2_database/uniref100.KO.1.dmnd
