#!/bin/bash

# edit the species name to match those in the tree file
# remove orthogroup OG0000000, as this one contained extremely large number of genes in only one species

sed \
    -e '1s/Cdentata/Castanea_dentata/g' \
    -e '1s/Fsylvatica.protein_longIso_chr/Fagus_sylvatica/g' \
    -e '1s/Lpolystachyus/Lithocarpus_polystachyus/g' \
    -e '1s/Qalba/Quercus_alba/g' \
    -e '1s/Qilex.protein_longIso_chr/Quercus_ilex/g' \
    -e '1s/Qmichauxii.hap1_braker_protein_longIso-Chr/Quercus_michauxii/g' \
    -e '1s/Qrubra/Quercus_rubra/g' \
    -e '1s/Qvirginiana/Quercus_virginiana/g' \
    -e '/OG0000000/d' \
    -e '/OG0000009/d' \
    gene_family_counts_v1.tsv \
    > gene_family_counts_v3.tsv

