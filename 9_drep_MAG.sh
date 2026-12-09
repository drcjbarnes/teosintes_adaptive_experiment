#!/usr/bin/bash
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --cpus-per-task=4
#SBATCH --mem=128G
#SBATCH --time=6:00:00
#SBATCH --mail-type END,FAIL
#SBATCH --mail-user c.barnes@sund.ku.dk

module load drep/3.5.0

# Input MAG directory
MAGDIR="MQ_HQ_bins"


########################################
# 99% ANI dereplication
########################################

dRep dereplicate drep_99 \
    -g ${MAGDIR}/*.fa \
    -pa 0.9 \
    -sa 0.99 \
    --S_algorithm fastANI \
    -comp 50 \
    -con 10 \
    -p 4

