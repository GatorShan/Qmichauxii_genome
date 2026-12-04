## Genome report: first whole-genome assembly of swamp chestnut oak (*Quercus michauxii*), a keystone species native to the southeastern United States

**Summary**: 

*Quercus michauxii* (2*n* = 2*x* = 24), commonly known as swamp chestnut oak, is endemic to hardwood forests in the North American Coastal Plain. The species plays a key role in maintaining bottomland and wetland biodiversity. In this study, we present the first nuclear genome assembly and annotation of *Q. michauxii*. The assembly is chromosome-level and phased. The haplotype 1 assembly contains 34,288 protein-coding genes, with a BUSCO completeness score of 99.4%. We also provide the first plastid and mitochondrial genomes for this species.

Comparative genomic analysis of Fagaceae revealed substantial structural divergence between *Fagus* and the other examined genera in the family, whereas a high collinearity was observed among the remaining genera, including *Quercus*. In addition, gene family evolution analysis identified rapid expansion of gene families involved in responses to oomycetes (water molds) in *Q. michauxii*, which may have facilitated its adaptation to moist bottomland habitats.

Notably, as part of the American Campus Tree Genome Project, this research was conducted in large part by undergraduates, and the sequenced individual is sampled from McCarty Woods, a designated Conservation Area on the University of Florida campus. This work highlights the value of genome assembly efforts as powerful tools for teaching genomics and supporting conservation initiatives. The *Quercus michauxii* genome provides a valuable resource for studying *Quercus*, a genus of significant ecological importance.

### 01-genome_profiling
- Scripts `01-jellyfish-count.srun` and `02-jellyfish-histo.srun` were used to count k-mers and generate a k-mer histogram from the HiFi reads. The k-mer histogram was then imported to GenomeScope 2.0 to infer nuclear genome characteristics.
- Script `03-smudgeplot.srun` was used to generate the smudgeplot.

### 02-organelle_genomes
- Script `01-oatk.srun` was used to assemble the plastid and mitochondrial genomes from the HiFi reads.

### 03-nuclear_genome_assembly
- hifiasm was used for genome assembly: `01-hifiasm.srun`
- The Hi-C reads were then mapped to the contigs (hifiasm output) using script `02-bwa-index-align-contig.srun`. The output sam file was converted to a sorted bam file using script `03-samtools-view-sort-hap1.srun`.
- Scaffolding using YaHS: `04-yahs-hap1.srun`
- To generate the Hi-C contact map, scripts `05-yahs-juicer-pre-hap1.srun` and `06-juicer_tools-hap1.srun` were used.

### 04-nuclear_genome_annotation
- Scripts `01-edta-hap1.srun` and `02-repeatmasker-hap1.srun` were used to annotate repeat sequences.
- Gene annotation: `03-braker3-hap1.srun`.
- Gene name renaming in the gff file was performed using script `gff_renamer.py`.
- Script `04-agat-longIso-extract.srun` was used to extract the longest isoform, CDS, and protein sequences.
- BUSCO scores were calculated using script `05-busco-longIso-aa.srun`.

### 05-WGD_inference
- Script `01-diamond_analysis.sh` and config file `dotplot.conf` were used.

### 06-comparative_genomics_GENESPACE
- Script `parse_annotations.Rmd` was used to parse the annotation files for examined genomes.
- Scripts `synteny.R` and `01-GENESPACE.srun` were used to generate the riparian plot.
- Script `re-plot.Rmd` was used to tweak (i.e., reorient certain chromosomes) the riparian plot.

### 07-gene_duplication_modes_doubletrouble
- Script `01-doubletrouble_dup-mod.Rmd` was used.

### 08-gene_family_evolution_CAFE5
- Script `01_orthofinder_v1.sh` was used to identify orthogroups (i.e., gene families).
- Script `02_cafe_input_parsing.sh` was used to parse the orthofinder results to CAFE5 input format. The script is copied from [here](https://github.com/ArtemisKotoula/CAFE5-Gene-Family-Evolution-from-OrthoFinder-Results/tree/main).
- Script `03_gene-family-count_file_edit.sh` was used to reformat the gene family count file and exclude gene families with extreme variance in gene copy number across species.
- Script `04_cafe_analysis_v11.srun` was used to run CAFE5. Results from this script led to the highest likelihood. The tree file that we used is `fagaceae_dated_tree_v1.nwk`.
- Script `05-plotting_v1.sh` was used to summarize and plot the CAFE5 results.
- Script `06_enrichment_v1.Rmd` was used to perform GO enrichment analyses of the significantly expanded and contracted gene families in *Q.michauxii*, and was also used to characterize the duplication modes of genes belonging to significantly expanded families.




