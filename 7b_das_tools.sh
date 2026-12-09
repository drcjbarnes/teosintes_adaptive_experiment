#!/usr/bin/bash
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --cpus-per-task=32
#SBATCH --mem=64G
#SBATCH --time=80:00:00
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=c.barnes@sund.ku.dk

module purge
module load conda

eval "$($(which conda) shell.bash hook)"
conda activate dastool

DAS_Tool -i /projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/6a_binning_semibin2/semibin2.contigs2bin.tsv,/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/6c_binning_SCGbinner/scgbinner_res/SCGBINNER_result.tsv,/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/6b_binning_vamb/vamb.contigs2bin.tsv \
-l semibin2,SCGbinner,vamb \
-c /projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses/medaka_out/consensus_min_2.5kbp.fasta \
-o dastool_grand_coassembly  --write_bins   --threads 32
