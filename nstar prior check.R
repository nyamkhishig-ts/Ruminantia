

### 1. Set working directory
setwd("C:/Users/nyamk/Desktop/BEAST/Project")

### 2. Load packages
library(treeio)
library(dplyr)
library(phytools)

### 3. Upload MCC.tre files 

tree_nstar1 <- treeio::read.beast("Ruminantia_species_30M_nstar1.MCC.tre")
tree_nstar4 <- treeio::read.beast("Ruminantia_species_last_30M_thinned.MCC.tre")

n_tips <- length(tree_nstar1@phylo$tip.label)  

### 4. Extract full per-node table with tip status + species name

get_node_table <- function(tree_obj) {
  as_tibble(tree_obj) %>%
    mutate(is_tip = node <= n_tips) %>%
    select(node, label, is_tip, lambda, lambda_median, mu, mu_median)
}

data_nstar1 <- get_node_table(tree_nstar1)
data_nstar4 <- get_node_table(tree_nstar4)

### 5. Extract highest / lowest median lambda across the WHOLE tree, with names

top_bottom_lambda <- function(data, n = 20) {
  list(
    highest = data %>% arrange(desc(lambda_median)) %>% head(n),
    lowest  = data %>% arrange(lambda_median) %>% head(n)
  )
}

nstar1_extremes <- top_bottom_lambda(data_nstar1)
nstar4_extremes <- top_bottom_lambda(data_nstar4)

nstar1_extremes$highest
nstar1_extremes$lowest
nstar4_extremes$highest
nstar4_extremes$lowest

### 5. Overall summary stats (median-based, per tree)
summary(data_nstar1$lambda_median)
summary(data_nstar4$lambda_median)

### 6.  Get species names under a specific internal node to check which specimens belong to lowest or highest valued nodes 
  descendants <- phytools::getDescendants(tree_obj@phylo, node = node_id)
  tip_ids <- descendants[descendants <= n_tips]
  tree_obj@phylo$tip.label[tip_ids]
}

get_clade_tips(tree_nstar1, node_id = 394, n_tips = n_tips) ### lowest
get_clade_tips(tree_nstar1, node_id = 274, n_tips = n_tips) ### one of the highest 
