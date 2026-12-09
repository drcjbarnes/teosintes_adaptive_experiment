#!/usr/bin/bash
#SBATCH --job-name=teo_hostremoval
#SBATCH --partition=cpuqueue
#SBATCH --qos=normal
#SBATCH --cpus-per-task=16
#SBATCH --mem=96G
#SBATCH --time=40:00:00
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --mail-user=c.barnes@sund.ku.dk

set -eo pipefail
module load minimap2/2.26
module load samtools
module load seqkit

DIR=/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses
REF_INDEX=/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/zea_host_all.mmi
IN=${DIR}/filtered_fastqs
OUT=${DIR}/non_host_fastqs
mkdir -p ${OUT}
cd ${DIR}

SUMMARY=${OUT}/host_removal_summary.tsv
echo -e "sample\ttotal_bp\tnonhost_bp\tpct_nonhost" > ${SUMMARY}

for fq in ${IN}/*_filtered.fastq; do
    sample=$(basename ${fq} _filtered.fastq)        # e.g. adaptive_barcode04, shotgun_barcode04
    out_fq=${OUT}/${sample}_nonhost.fastq.gz

    if [[ -s ${out_fq} ]]; then echo "Skipping ${sample}: already done"; continue; fi
    echo "$(date) Processing ${sample}"

    # map to combined Zea host reference; keep only unmapped reads
    minimap2 -ax map-ont -t 16 ${REF_INDEX} ${fq} 2> ${OUT}/${sample}_minimap2.log \
      | samtools fastq -f 4 - 2> /dev/null | gzip > ${out_fq}

    tot=$(seqkit stats -T ${fq} | awk 'NR==2{print $5}')
    nh=$(seqkit stats -T ${out_fq} | awk 'NR==2{print $5}')
    echo -e "${sample}\t${tot}\t${nh}\t$(awk -v n=${nh} -v t=${tot} 'BEGIN{printf "%.1f", 100*n/t}')" >> ${SUMMARY}
    echo "$(date) Done ${sample}"
done

column -t ${SUMMARY}