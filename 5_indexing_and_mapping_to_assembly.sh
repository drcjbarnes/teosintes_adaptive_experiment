#!/usr/bin/bash
#SBATCH --array=0-23
#SBATCH --partition=cpuqueue
#SBATCH --cpus-per-task=16
#SBATCH --mem=24G
#SBATCH --time=2:00:00

module load minimap2/2.29 samtools

DIR=/projects/barleymicrobreed/data/Aditya_data/teo_adaptive/combined_analyses
FASTQS=( $DIR/non_host_fastqs/*barcode*.fastq.gz )
fq=${FASTQS[$SLURM_ARRAY_TASK_ID]}
sample=$(basename $fq .fastq.gz)

minimap2 -t 16 -ax map-ont $DIR/mapped_reads/combined_medaka.min2.5k.mmi $fq \
    | samtools sort -@ 4 -m 2G -T $DIR/mapped_reads/tmp_$sample -o $DIR/mapped_reads/$sample.sorted.bam -
samtools index $DIR/mapped_reads/$sample.sorted.bam