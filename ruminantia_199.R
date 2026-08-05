
## Dated mammal phylogeny available here: https://github.com/sabifo4/mammals_dating/blob/main/02_SeqBayes_S2/03_Generate_final_mammal_tree/4705sp.t

### 1. Set working directory
setwd("C:/Users/nyamk/Desktop/BEAST/Project")

### 2. Load package

library(ape)


### 3. Upload tree file: Download it from github lnk above 

mammal_tree <- ape::read.nexus("4705sp.tree")
tip_labels <- mammal_tree$tip.label
length(tip_labels)

### 4. Separate ruminant tips that are valid in MDD version 2.4 

tips_to_keep <-  c("aepyceros_melampus", "alcelaphus_buselaphus",
                   "beatragus_hunteri", "connochaetes_gnou", 
                   "connochaetes_taurinus", "damaliscus_lunatus",
                   "damaliscus_pygargus", "antidorcas_marsupialis",                    
                   "antilope_cervicapra", "eudorcas_rufifrons",                   
                   "eudorcas_thomsonii",  "gazella_arabica",                 
                   "gazella_bennettii", "gazella_cuvieri",                     
                   "gazella_dorcas", "gazella_gazella",              
                   "gazella_leptoceros", "gazella_marica", 
                   "gazella_spekei", "gazella_subgutturosa",                      
                   "litocranius_walleri", "nanger_dama",                       
                   "nanger_granti",  "nanger_soemmerringii", 
                   "saiga_tatarica", "ourebia_ourebi",
                   "procapra_gutturosa", "procapra_picticaudata",
                   "procapra_przewalskii", "dorcatragus_megalotis",
                   "madoqua_guentheri", "madoqua_kirkii", 
                   "madoqua_saltiana", "raphicerus_campestris",
                   "raphicerus_melanotis", "raphicerus_sharpei",                   
                   "ammotragus_lervia", "arabitragus_jayakari",                   
                   "budorcas_taxicolor", "budorcas_taxicolor_tibetana",                   
                   "capra_aegagrus", "capra_caucasica",                 
                   "capra_cylindricornis", "capra_falconeri",               
                   "capra_hircus", "capra_ibex",                          
                   "capra_nubiana", "capra_pyrenaica_hispanica",             
                   "capra_sibirica", "hemitragus_jemlahicus",              
                   "oreamnos_americanus", "nilgiritragus_hylocrius",
                   "ovis_ammon", "ovis_aries",
                   "ovis_canadensis", "ovis_dalli",
                   "ovis_orientalis_gmelini", "ovis_nivicola",
                   "ovis_vignei", "pseudois_nayaur",
                   "rupicapra_pyrenaica", "rupicapra_rupicapra",
                   "capricornis_crispus", "capricornis_sumatraensis",
                   "capricornis_swinhoei", "naemorhedus_baileyi",
                   "naemorhedus_caudatus", "naemorhedus_goral",
                   "naemorhedus_griseus", "ovibos_moschatus",
                   "pantholops_hodgsonii", "cephalophus_callipygus",
                   "cephalophus_leucogaster", "cephalophus_natalensis",
                   "cephalophus_niger", "cephalophus_nigrifrons",
                   "cephalophus_ogilbyi", "cephalophus_rubidus",
                   "cephalophus_rufilatus", "cephalophus_weynsi",               
                   "cephalophus_zebra", "cephalophus_dorsalis",
                   "cephalophus_jentinki", "cephalophus_silvicultor",
                   "cephalophus_spadix", "cephalophus_adersi",                   
                   "philantomba_maxwellii", "philantomba_monticola",                  
                   "sylvicapra_grimmia", "addax_nasomaculatus",                  
                   "hippotragus_equinus", "hippotragus_niger",  
                   "oryx_beisa", "oryx_dammah",                          
                   "oryx_leucoryx", "oryx_gazella",
                   "neotragus_pygmaeus", "oreotragus_oreotragus",                 
                   "neotragus_moschatus", "neotragus_batesi", 
                   "kobus_ellipsiprymnus", "kobus_kob",
                   "kobus_leche", "kobus_megaceros",                           
                   "kobus_vardonii", "pelea_capreolus",
                   "redunca_arundinum", "redunca_fulvorufula",
                   "redunca_redunca", "boselaphus_tragocamelus",
                   "tetracerus_quadricornis",
                   "bos_bison", "bos_bonasus",
                   "bos_frontalis", "bos_gaurus",
                   "bos_grunniens", "bos_javanicus",
                   "bos_mutus", "bos_primigenius",                            
                   "bos_sauveli", "bos_taurus",
                   "bubalus_bubalis", "bubalus_depressicornis",
                   "bubalus_mindorensis", "bubalus_quarlesi",                
                   "syncerus_caffer", "pseudoryx_nghetinhensis",
                   "tragelaphus_angasii", "tragelaphus_buxtoni",
                   "tragelaphus_derbianus", "tragelaphus_eurycerus",  
                   "tragelaphus_imberbis", "tragelaphus_oryx",  
                   "tragelaphus_scriptus", "tragelaphus_spekii",
                   "tragelaphus_strepsiceros",  
                   "moschus_anhuiensis", "moschus_berezovskii",
                   "moschus_chrysogaster", "moschus_fuscus",
                   "moschus_leucogaster", "moschus_moschiferus",                 
                   "alces_alces", "hydropotes_inermis",
                   "capreolus_pygargus", "capreolus_capreolus",
                   "mazama_rufina", "blastocerus_dichotomus",
                   "hippocamelus_bisulcus", "hippocamelus_antisensis", 
                   "mazama_americana", "mazama_temama",
                   "odocoileus_hemionus", "mazama_pandora", 
                   "odocoileus_virginianus", "ozotoceros_bezoarticus",
                   "mazama_nemorivaga", "pudu_mephistophiles", 
                   "pudu_puda", "rangifer_tarandus",
                   "mazama_gouazoupira", "axis_axis", 
                   "axis_porcinus", "cervus_albirostris",
                   "cervus_canadensis_canadensis", "cervus_elaphus",
                   "cervus_elaphus_hanglu", "cervus_nippon",
                   "dama_dama", "dama_mesopotamica", 
                   "elaphurus_davidianus", "rucervus_duvaucelii",     
                   "rucervus_eldii", "rucervus_schomburgki",  
                   "cervus_alfredi", "cervus_timorensis",
                   "cervus_unicolor", "elaphodus_cephalophus", 
                   "muntiacus_crinifrons", "muntiacus_feae", 
                   "muntiacus_gongshanensis", "muntiacus_muntjak",
                   "muntiacus_putaoensis", "muntiacus_reevesi",
                   "muntiacus_rooseveltorum", "muntiacus_truongsonensis",
                   "muntiacus_muntjak_vaginalis", "muntiacus_vuquangensis", 
                   "giraffa_camelopardalis", "giraffa_camelopardalis_giraffa",
                   "giraffa_camelopardalis_reticulata", "giraffa_camelopardalis_tippelskirchi",
                   "okapia_johnstoni", "antilocapra_americana",  
                   "hyemoschus_aquaticus", "moschiola_meminna",
                   "tragulus_javanicus", "tragulus_kanchil",                     
                   "tragulus_napu" )

### 5. Prune tips that are not part of tips to keep 

tips_to_prune <- mammal_tree[!mammal_tree %in% tips_to_keep]
ruminantia_MDD <- drop.tip(artio_phylo, tips_to_prune)

length(ruminantia_MDD$tip.label)

### 6. Change tip labels match to MDD v.2.4

rename_table <- data.frame(
  old = c(
    "budorcas_taxicolor_tibetana",
    "ovis_orientalis_gmelini",
    "cephalophus_callipygus", 
    "cephalophus_leucogaster", 
    "cephalophus_natalensis",
    "cephalophus_niger", 
    "cephalophus_nigrifrons",
    "cephalophus_ogilbyi", 
    "cephalophus_rubidus",
    "cephalophus_rufilatus", 
    "cephalophus_weynsi",               
    "cephalophus_zebra",
    "cephalophus_adersi",
    "neotragus_moschatus", 
    "neotragus_batesi", 
    "mazama_rufina",
    "mazama_pandora",
    "mazama_nemorivaga", 
    "pudu_mephistophiles",
    "mazama_gouazoupira",
    "cervus_elaphus_hanglu",
    "cervus_alfredi", 
    "cervus_timorensis",
    "cervus_unicolor",
    "muntiacus_muntjak_vaginalis",
    "giraffa_camelopardalis_giraffa",
    "giraffa_camelopardalis_reticulata", 
    "giraffa_camelopardalis_tippelskirchi"
  ),
  new = c(
    "budorcas_tibetana",
    "ovis_gmelinii",
    "cephalophorus_callipygus", 
    "cephalophorus_leucogaster", 
    "cephalophorus_natalensis", 
    "cephalophorus_niger", 
    "cephalophorus_nigrifrons", 
    "cephalophorus_ogilbyi", 
    "cephalophorus_rubidus", 
    "cephalophorus_rufilatus", 
    "cephalophorus_weynsi", 
    "cephalophula_zebra", 
    "leucocephalophus_adersi", 
    "nesotragus_batesi", 
    "nesotragus_moschatus", 
    "andinocervus_rufinus",
    "odocoileus_pandora",
    "passalites_nemorivagus", 
    "pudella_mephistophiles",
    "subulo_gouazoubira",
    "cervus_hanglu",
    "rusa_alfredi", 
    "rusa_timorensis",
    "rusa_unicolor",
    "muntiacus_vaginalis",
    "giraffa_giraffa",
    "giraffa_reticulata", 
    "giraffa_tippelskirchi"
    
  ),
  stringsAsFactors = FALSE
)

for(i in seq_len(nrow(rename_table))) {
  ruminantia_MDD$tip.label[
    ruminantia_MDD$tip.label == rename_table$old[i]
  ] <- rename_table$new[i]
}

### 7. Fix edge length 

ruminantia_MDD$edge.length <- ruminantia_MDD$edge.length * 100
max(node.depth.edgelength(ruminantia_MDD))

### 8. Write tre file 

ape::write.nexus(ruminantia_MDD, file = "Ruminantia_species_199.tre")

### 9. Create an empty alignment and write nexus file of it

tr <-  ape::read.nexus(file = "Ruminantia_species_199.tre")
seq <- rep("N", length(tr$tip.label))
names(seq) <- tr$tip.label
ape::write.nexus.data(seq, file = "Ruminantia_species_199_empty_alignment.nex", format = "dna", gap = "-", missing = "?", interleaved = FALSE)

### 10. Write newick file for MSBD 
ape::write.tree(ruminantia_MDD, file = "Ruminantia_species_199.newick")
