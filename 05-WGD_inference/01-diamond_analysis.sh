#!/bin/bash

#SBATCH --job-name=diamond_wgdi    # Job name 

#SBATCH --mail-type=ALL          # Mail events 

#SBATCH --mail-user=permafrostalan06@gmail.com     # Where to send mail 

#SBATCH --ntasks=1                    # Run on a single CPU 

#SBATCH --mem=128gb                     # Job memory request 

#SBATCH --cpus-per-task=15

#SBATCH --time=20:00:00               # Time limit hrs:min:sec 

#SBATCH --output=diamond_wgdi_%j.log   # Standard output and error log 

#SBATCH --qos=soltis-b

cd /blue/soltis/al.thomas/Quercus_michauxii_genome/2_wgd/wgdi_analysis/1_data_prep

module load diamond
diamond makedb \
    --in Vitis_vinifera_protein.filtered.pep.fasta \
    --db Vitis_vinifera_db

cd /blue/soltis/al.thomas/Quercus_michauxii_genome/2_wgd/wgdi_analysis/1_data_prep

diamond blastp \
    --query Q_michauxii_protein.pep.fasta \
    --db Vitis_vinifera_db \
    --out Quercus_michauxii_vs_Vitis_vinifera_new.blast \
    --outfmt 6 \
    --evalue 1e-5 \
    --max-target-seqs 10 \
    --threads 96
