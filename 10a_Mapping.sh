#!/usr/bin/bash
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --cpus-per-task=16
#SBATCH --mem=32G
#SBATCH --time=04:00:00
#SBATCH --array=1-24
#SBATCH --output=log_files/map_%A_%a.out
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=c.barnes@sund.ku.dk

set -euo pipefail
module load minimap2 samtools

D=/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses
REF=${D}/mag_catalogue.fa
OUT=${D}/abundance_bams_derep180

[[ "${D}" == *teo_adaptive* ]] || { echo "wrong dataset"; exit 1; }
[ -s "${REF}" ] || { echo "reference missing: ${REF}"; exit 1; }
mkdir -p ${OUT} ${D}/tmp_sort

R=$(ls ${D}/non_host_fastqs/*_nonhost.fastq.gz | sed -n "${SLURM_ARRAY_TASK_ID}p")
[ -n "${R}" ] || { echo "no fastq for task ${SLURM_ARRAY_TASK_ID}"; exit 1; }
S=$(basename ${R} _nonhost.fastq.gz)

[ -s "${OUT}/${S}.bam.bai" ] && { echo "${S} already done"; exit 0; }

minimap2 -ax map-ont -t 16 --secondary=no ${REF} ${R} \
  | samtools sort -@ 4 -m 2G -T ${D}/tmp_sort/${S} -o ${OUT}/${S}.bam -

NSQ=$(samtools view -H ${OUT}/${S}.bam | grep -c '^@SQ')
[ "${NSQ}" -eq 9804 ] || { echo "FAIL ${S}: ${NSQ} refs in header, expected 9804"; rm -f ${OUT}/${S}.bam; exit 1; }

samtools index ${OUT}/${S}.bam
samtools flagstat ${OUT}/${S}.bam > ${OUT}/${S}.flagstat