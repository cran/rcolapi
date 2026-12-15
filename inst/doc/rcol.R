## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----setup--------------------------------------------------------------------
library(rcolapi)

## ----eval = FALSE-------------------------------------------------------------
# col_key()      # Pinned integer dataset key of the latest extended release
# col_refresh()  # Re-resolve to the newest release

## ----eval = FALSE-------------------------------------------------------------
# clb_col_release("monthly")                  # "3LR"   latest monthly base release
# clb_col_release("monthly", extended = TRUE) # "3LXR"  latest monthly extended release
# clb_col_release("annual")                   # e.g. "COL25"
# 
# # List all available COL releases
# clb_col_releases()

## ----eval = FALSE-------------------------------------------------------------
# # Clean 9-column verification
# col_check_name(c("Werneria nubigena", "Panthera leo", "Schinus molle"))
# 
# # Detailed match with classification
# col_match("Panthera leo")
# 
# # Inspect homonym candidates
# col_match_verbose("Oenanthe")
# 
# # Match many names in parallel
# col_match_checklist(c("Panthera leo", "Bufo bufo", "Abies alba"))

## ----eval = FALSE-------------------------------------------------------------
# clb_match("Felis catus", dataset = "COL25")
# clb_match("Bellis perennis", dataset = 2099)

## ----eval = FALSE-------------------------------------------------------------
# # Hierarchical classification in Wide or Long format
# col_classification("Schinus molle", wide = TRUE)
# 
# # Synonyms for single or multiple species
# col_synonyms(c("Werneria nubigena", "Panthera leo"))
# 
# # Vernacular/common names with species traceability (scientific_name column)
# col_vernacular(c("Werneria nubigena", "Panthera leo"))
# 
# # Geographic distribution in tidy format
# col_distribution(c("Werneria nubigena", "Schinus molle"))

## ----eval = FALSE-------------------------------------------------------------
# clb_parse_name("Abies alba Mill. var. alpina")
# 
# clb_parsers()
# clb_parse("rank", c("spec", "fam.", "ssp"))

## ----eval = FALSE-------------------------------------------------------------
# # Dataset search & metadata
# clb_dataset_search("mammal")
# col_dataset_metrics()
# 
# # Navigate the tree
# roots <- col_tree()
# col_children("Panthera")
# 
# # Search usages
# col_usage_search("Felidae")
# col_suggest("Panth")

## ----eval = FALSE-------------------------------------------------------------
# batch <- col_match_checklist(c("Panthera leo", "Schinus molle"))
# failed <- batch[is.na(batch$match), ]
# unmatched <- batch[!is.na(batch$match) & !batch$match, ]
# matched <- batch[!is.na(batch$match) & batch$match, ]
# failed[c("verbatim_name", "error")]

## ----eval = FALSE-------------------------------------------------------------
# species <- c("Panthera leo", "Schinus molle")
# distribution <- col_distribution(species)
# distribution$queried_name <- species[distribution$input_row]
# 
# # Add status, gazetteer, remarks and reference metadata
# col_distribution(species, full = TRUE)
# 
# # Resolve an ID or a verification result before formatting the classification
# col_classification("4CGXP", wide = TRUE)
# verified <- col_check_name("Schinus molle")
# col_classification(verified, wide = TRUE)
# 
# # Keep nested API responses intact and aligned with each input
# responses <- col_usage(species, .raw = TRUE)
# responses[[1]]

