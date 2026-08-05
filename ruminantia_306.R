## Dated mammal phylogeny available here: https://github.com/sabifo4/mammals_dating/blob/main/02_SeqBayes_S2/03_Generate_final_mammal_tree/4705sp.t

### 1. Set working directory
setwd("C:/Users/nyamk/Desktop/BEAST/Project")

### 2. Load package

library(ape)

### 3. Upload tree file: Download it from github link above 

mammal_tree <- treeio::read.mcmctree("Artiodactyla-time.tree") ### input tree of 4705 tree

print(mammal_tree)

pure_phylo <- mammal_tree@phylo

### 4. Find the Ruminantia MRCA node, this time we did not updated specimens name according to MDD v.2.4
ruminantia_node <- ape::getMRCA(pure_phylo, tip = c("capra_falconeri", "hyemoschus_aquaticus"))
ruminantia_node

### 5. Extract everything descending from that node
ruminantia_306 <- ape::extract.clade(pure_phylo, node = ruminantia_node)

length(ruminantia_306$tip.label)   

### 6. Fix edge length 

ruminantia_306$edge.length <- ruminantia_306$edge.length * 100

### 7.Check root height
max(node.depth.edgelength(ruminantia_306))   

### 8. Write tre file 
ape::write.nexus(ruminantia_306, file = "Ruminantia_subspecies_306.tre")

### 9. Create an empty alignment and write nexus file of it

ape::write.tree(ruminantia_306, file = "Ruminantia_subspecies_306_newick.tre")

tr <- ape::read.nexus(file = "Ruminantia_subspecies_306.tre")
seq <- rep("N", length(tr$tip.label))
names(seq) <- tr$tip.label

### 10. Write newick file for MSBD 

ape::write.nexus.data(seq, file = "empty_alignment_306.nex", format = "dna", gap = "-", missing = "?", interleaved = FALSE)

