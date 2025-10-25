#!/bin/bash

# Create output directory
mkdir -p collapsed_tables

# Collapse and export at multiple levels
for level in 2 3 4 5 6 7; do
  echo "Processing level $level"


  # Export to BIOM
  qiime tools export \
    --input-path table-level-${level}.qza \
    --output-path level-${level}

  # Convert BIOM to TSV (optional)
  biom convert \
    -i level-${level}/feature-table.biom \
    -o level-${level}/feature-table.tsv \
    --to-tsv
done
