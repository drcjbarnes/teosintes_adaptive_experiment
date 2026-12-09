#!/usr/bin/bash
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=02:00:00
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=c.barnes@sund.ku.dk
#SBATCH --job-name=gtdbtk_classify

set -euo pipefail

module purge
module load conda 
eval "$($(which conda) shell.bash hook)"
conda activate gtdbtk-env
export GTDBTK_DATA_PATH=/projects/barleymicrobreed/data/release226

gtdbtk identify --genome_dir drep_99/dereplicated_genomes/ --out_dir final_taxonomy/gtdb_id --extension fa --cpus 16
gtdbtk align --identify_dir final_taxonomy/gtdb_id --out_dir final_taxonomy/gtdb_align --cpus 16
gtdbtk infer --msa_file final_taxonomy/gtdb_align/align/gtdbtk.bac120.user_msa.fasta.gz --out_dir final_taxonomy/gtdb_tree --cpus 16


