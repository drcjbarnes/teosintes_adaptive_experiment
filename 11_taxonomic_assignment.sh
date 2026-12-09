#!/usr/bin/bash
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --cpus-per-task=16
#SBATCH --mem=200G
#SBATCH --time=40:00:00
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=c.barnes@sund.ku.dk
#SBATCH --job-name=gtdbtk_classify

module purge
module load conda 
eval "$($(which conda) shell.bash hook)"
conda activate gtdbtk-env
export GTDBTK_DATA_PATH=/projects/barleymicrobreed/data/release226

gtdbtk classify_wf --genome_dir /projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/MQ_HQ_bins --out_dir final_taxonomy --cpus 16 -x fa