# The following script is used to run the synteny analysis

# Load library
library(GENESPACE)

# Set directories
wd <- "/blue/soltis/shan158538/quercus_genome/07-comparative_genomics/02-synteny_v1"
path2mcscanx <- "/apps/mcscanx/20130328/bin"

# The function init_genespace does most of the heavy lifting in terms of checking to make sure 
# that the input data is OK. It also produces the correct directory structure and corresponding paths for the GENESPACE run.
gpar <- init_genespace(
  wd = wd,
  nCores=5,
  path2mcscanx = path2mcscanx)

# The function run_genespace conduct the GENESPACE run
out <- run_genespace(gpar)

# Settings of the riparian plots
ripd <- plot_riparian(
  gsParam = out,
  genomeIDs = c("Quercus.michauxii_hap2", "Quercus.michauxii_hap1", "Quercus.alba", "Quercus.virginiana", "Quercus.rubra", "Quercus.ilex", "Lithocarpus.polystachyus", "Castanea.dentata", "Fagus.sylvatica"),
  refGenome = "Quercus.michauxii_hap1", 
  useRegions = FALSE)
  