#!/usr/bin/bash
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=03:00:00
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=c.barnes@sund.ku.dk

set -euo pipefail
module load minimap2 samtools

D=/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses
OUT=${D}/MAG_bam_files
mkdir -p ${OUT} ${D}/tmp_sort

for f in ${D}/non_host_fastqs/*_nonhost.fastq.gz; do
    sample=$(basename $f _nonhost.fastq.gz)
    minimap2 -ax map-ont -t 16 --secondary=no ${D}/mag_catalogue.mmi $f \
      | samtools sort -@ 16  -T ${D}/tmp_sort/${sample} -o ${OUT}/${sample}.bam -
    samtools index ${OUT}/${sample}.bam
done