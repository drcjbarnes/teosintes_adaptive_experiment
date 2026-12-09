#!/bin/bash
#SBATCH --job-name=chopper
#SBATCH --nodes=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --time=2:00:00
#SBATCH --mail-type=begin,end,fail        # send email when job begins
#SBATCH --mail-user=c.barnes@sund.ku.dk

module load chopper

#!/bin/bash
#SBATCH --job-name=chopper
#SBATCH --nodes=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --time=4:00:00
#SBATCH --mail-type=begin,end,fail
#SBATCH --mail-user=c.barnes@sund.ku.dk


module load chopper

MINQ=10
MINLEN=1000

mkdir -p filtered_fastqs
files=(raw_fastqs/*.fastq)
[ ${#files[@]} -gt 0 ] || { echo "No .fastq files in raw_fastqs/" >&2; exit 1; }

for fq in "${files[@]}"; do
    name=$(basename "$fq" .fastq)
    chopper -q "$MINQ" -l "$MINLEN" -t "$SLURM_CPUS_PER_TASK" -i "$fq" > "filtered_fastqs/${name}_filtered.fastq"
done


