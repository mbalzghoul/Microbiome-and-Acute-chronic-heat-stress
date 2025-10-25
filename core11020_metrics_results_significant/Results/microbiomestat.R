library(MicrobiomeStat)
library(biomformat)
# Define paths to your QIIME2 files
# NOTE: Update these paths to point to the location of the files on your computer.
otuqza_file <- "E:/2025_JUST_work/microbiome and transc/table.qza"
taxaqza_file <- "E:/2025_JUST_work/microbiome and transc/taxonomy.qza"
sample_file <- "E:/2025_JUST_work/microbiome and transc/metadata.tsv"
treeqza_file <- "E:/2025_JUST_work/microbiome and transc/rooted_tree.qza"

# Import QIIME2 data into a MicrobiomeStat data object
data.obj <- mStat_import_qiime2_as_data_obj(
  otu_qza = otuqza_file, 
  taxa_qza = taxaqza_file,
  sam_tab = sample_file, 
  tree_qza = treeqza_file
)

data.obj

test.list <- generate_taxa_test_single(
  data.obj = data.obj,
  group.var = "Group",
  feature.dat.type = "count",
  feature.level = c("Phylum","Genus","Family"),
  prev.filter = 0.1,
  abund.filter = 0.0001
)

# # Generate volcano plots
# volcano_plots <- generate_taxa_volcano_single(
#   data.obj = data.obj,
#   group.var = "Group",
#   test.list = test.list,
#   feature.sig.level = 0.1,
#   feature.mt.method = "fdr"
# )
# volcano_plots
# 
# heat <- generate_taxa_heatmap_single(
#   data.obj = data.obj,
#   subject.var = "Group",
#   time.var = NULL,
#   t.level = NULL,
#   feature.level = c("Genus"),
#   feature.dat.type = "count",
#   features.plot = NULL,
#   top.k.plot = NULL,
#   top.k.func = NULL,
#   prev.filter = 0.1,
#   abund.filter = 0.1,
#   base.size = 10,
#   palette = NULL,
#   pdf = TRUE,
#   file.ann = NULL,
#   pdf.wid = 11,
#   pdf.hei = 8.5
# )
# heat
# 
# plot <- generate_taxa_boxplot_single(
#   data.obj = data.obj,
#   subject.var = "Group",
#   group.var = "Group",
#   strata.var = NULL,
#   feature.level = c("Phylum"),
#   feature.dat.type = "count",
#   features.plot = NULL,
#   top.k.plot = 8,
#   top.k.func = "mean",
#   transform = "log",
#   prev.filter = 0,
#   abund.filter = 0,
#   base.size = 16,
#   theme.choice = "bw",
#   custom.theme = NULL,
#   palette = NULL,
#   pdf = TRUE,
#   file.ann = NULL,
#   pdf.wid = 11,
#   pdf.hei = 8.5
# )
# plot
# Load the dataset
data.obj = data.obj

# Specify variable names
group.var = "Group" # Variable used for grouping samples, primary variable of interest
# vis.adj.vars = c("sex") # Covariates whose effects need to be removed before visualization
# test.adj.vars = c("sex") # Covariates whose effects need to be adjusted in statistical tests
subject.var = "Group" # Variable used for subject identification
# time.var = "time" # Variable used for time points

# Specify diversity indices
alpha.name = c("shannon", "observed_species") # Alpha diversity indices to calculate
dist.name = c("BC",'Jaccard') # Beta diversity indices to calculate

# Specify feature levels for visualization and testing
vis.feature.level = c("Phylum", "Family", "Genus") # Feature levels for visualization to have an overview of the data
test.feature.level = "Family" # Feature level to use for testing

# Specify other parameters
feature.dat.type = "count" # Type of the feature data
theme.choice = "bw" # Theme choice for the plots
base.size = 20 # Base size for the plots

# Parameters for multiple testing. Following setting is just for illustration. In real data analysis, multiple testing correction should always be applied.  
feature.mt.method = "none" # Multiple testing method for differential feature analysis
feature.sig.level = 0.2 # Significance level cutoff for highlighting differential features 

# Specify output file
output.file = "path/to/mStat_generate_report_single_example.pdf" # Replace with your own file path for the output report

# Specify optional parameters
dist.obj = NULL # Replace with a pre-computed distance matrix if available
alpha.obj = NULL # Replace with a pre-computed alpha diversity matrix if available
depth = NULL # Replace with a desired rarefaction depth, if NULL, minimum depth will be used
# t.level = "1" # Replace with a desired time level if time points have multiple levels
feature.box.axis.transform = "sqrt" # Axis transformation for feature boxplots
strata.var = "Group" # Variable to stratify on in visualization

# Specify parameters for feature retention
bar.area.feature.no = 20 # Number of top abundant features to retain in barplot and areaplot
heatmap.feature.no = 20 # Number of top abundant features to retain in heatmap
dotplot.feature.no = 40 # Number of top abundant features to retain in dotplot

# Run the function
mStat_generate_report_single(
  data.obj = data.obj,
  dist.obj = dist.obj,
  alpha.obj = alpha.obj,
  group.var = group.var,
  subject.var = subject.var,
  alpha.name = alpha.name,
  depth = depth,
  dist.name = dist.name,
  feature.box.axis.transform = feature.box.axis.transform,
  strata.var = strata.var,
  vis.feature.level = vis.feature.level,
  test.feature.level = test.feature.level,
  feature.dat.type = feature.dat.type,
  bar.area.feature.no = bar.area.feature.no,
  heatmap.feature.no = heatmap.feature.no,
  dotplot.feature.no = dotplot.feature.no,
  feature.mt.method = feature.mt.method,
  feature.sig.level = feature.sig.level,
  theme.choice = theme.choice,
  base.size = base.size,
  output.file = output.file
)

