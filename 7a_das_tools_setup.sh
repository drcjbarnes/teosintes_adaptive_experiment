

#Need to edit concoct_out stuff. Non bins mess it up.
#Need to edit metabat2 to make a subdirectory of bins only.

module purge
module load conda
eval "$($(which conda) shell.bash hook)"
conda activate dastool

#Need to activate dastools for the Fasta_to_Cong2Bin.sh script to work. 

#Run all three binning scripts. Then do the following: 

#semibin2 setup
Unzip all bins if gzipped. 
Fasta_to_Contig2Bin.sh -i output_bins -e fa > semibin2.contigs2bin.tsv

#Metabat2 setup - Make clean bin directory. 
Fasta_to_Contig2Bin.sh -i metabat2_bins -e fa > metabat2.contigs2bin.tsv

#vamb setup
awk 'NR>1 {print $2"\t"$1}' vae_clusters_unsplit.tsv > vamb.contigs2bin.tsv


###############IGNORE################
#vamb needed an additional curation stage as the output file was buggy. I think this can be merged to a single stage.
tail -n +2 vamb.contigs2bin.tsv | \
awk '{print $2 "\tvamb_" $1}' > vamb.contigs2bin.fixed.tsv

#Make vamb bins uniquely named. 
for f in bins/*.fna; do
    bn=$(basename "$f" .fna)
    mv "$f" "bins/vamb_${bn}.fna"
done
###############IGNORE################ -> Unless you get problems, then try. 


eval "$($(which conda) shell.bash hook)"
conda activate dastool

#Semibin2 input
/projects/barleymicrobreed/data/brachy_data/4_ALT_binning_semibin2/semibin2.contigs2bin.tsv

#metabat2 input
/projects/barleymicrobreed/data/brachy_data/5_binning_metabat2/grand_coassembly_noBC06_metabat2/metabat2.contigs2bin.tsv

#vamb input
/projects/barleymicrobreed/data/brachy_data/6_binning_VAMB/grand_coassembly_noBC6/vamb.contigs2bin.tsv


#Make sure the bin directories only contain fasta (can be any extension, .fa, .fasta, .fna).

DAS_Tool -i /projects/barleymicrobreed/data/brachy_data/4_ALT_binning_semibin2/semibin2.contigs2bin.tsv,/projects/barleymicrobreed/data/brachy_data/5_binning_metabat2/grand_coassembly_noBC06_metabat2/metabat2.contigs2bin.tsv,/projects/barleymicrobreed/data/brachy_data/6_binning_VAMB/grand_coassembly_noBC6/vamb.contigs2bin.tsv \
-l semibin2,metabat2,vamb \
-c /projects/barleymicrobreed/data/brachy_data/mapped_reads/grand_coassembly_noBC06/combined_medaka.min2.5k.fasta \
-o dastool_grand_coassembly  --write_bins   --threads 32


#combined_medaka.min2.5k.fasta -> this is you assembly (i.e. from MEGAHIT). 