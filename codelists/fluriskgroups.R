
###set up
library(tidyverse)
library(stringr)
library(haven)
library(data.table)
med_aurum<- data.table(haven::read_dta("CPRDAurumMedical.dta"))
med_aurum[, medcoideid := as.character(medcodeid)]
prod_aurum <- haven::read_dta("CPRDAurumProduct.dta")


#function for looking up the terms
term_lookup <- function(terms){
  #result list for all the searched terms
  list_terms <- list()
  
  for(i in 1:length(terms)){
    
    index <- grep(terms[i], med_aurum$term, ignore.case=T)
    list_terms[[i]]<- med_aurum[index,]
  }
  
  #generate one data frame deduplicating entries
  df <- list_terms[[1]]
  for(i in 2:length(list_terms)){
    df <- unique(rbind(df, list_terms[[i]]))
  }
  
  df<-df%>%
    arrange(originalreadcode )
  return(df)
}

prod_lookup <- function(terms){
  #result list for all the searched terms
  list_terms <- list()
  
  for(i in 1:length(terms)){
    
    index_1 <- grep(terms[i], prod_aurum$termfromemis, ignore.case=T)
    index_2 <- grep(terms[i], prod_aurum$drugsubstancename, ignore.case=T)
    index <- c(index_1, index_2)
    list_terms[[i]]<- prod_aurum[index,]
    
  }
  
  #generate one data frame deduplicating entries
  df <- list_terms[[1]]
  for(i in 2:length(list_terms)){
    df <- unique(rbind(df, list_terms[[i]]))
  }
  
  df<-df%>%
    arrange(termfromemis)
  return(df)
}

all_excl <- c("*history*", "*fh*", "* in relative", "relative", "*resolved", 
              "*h/o*", "*h/o:*",
                "letter", "call", "invitation", "invited",
                                  "information", "letter", "leaflet", 
                                  "clinic", "registration", "contact", "care",
              "*seen * clinic*", 
              #"management", "plan", "review",
              "education", "*planned*", "*carrier*" , 
              "*excluded*", "*on exam*", "*mutation*" ,"*severity*" ,"*no longer in place*" ,"*trial*" , 
              "staff group", "nurse", 
                "declined", "not attend", "DNA", "refused", "deni*", "not done",
                              "not-required", "not required",
                "suspected","risk", "negative", "excluded", "no evidence",
              "not susp*", "*age at diagnosis*",  "*resolved*", 
                "enhance", "pilot", "trial", "*quality indicator*",
              "*date * diagnos*" , "*antibody level*", "*suitable for*",
              "*blood test*",
              "*staff group*" ,"*gp*ooh*", "*gp*out of hour*",
                "quality", "pathway", "member", "registry", "plan*", "diary", 
                "score", "test", "item", "questionnaire", "assessment", "screening",
                            "rate", "rotate", "examin*", "level", "time", "scale", 
              "monitor", "treatment stopped", "card", "passport", "referral", 
              "signposting", "advised", "record*", "audit", "consent given", "dissent*",
              "consent*", "interest in", "study", "advice", "refer*", "*discuss*",
              "did not complete", "participant", "unsuitable", "*at risk*",
                "allergy", "adverse reaction", "adverse", "poisoning", "iatrogen", "iatrogenic",
                "serum", "titer", "antibod*")
#KEY CRITERA
# - DIAGNOSIS
# - INTERVENTION
# - REVIEW

################################################################################
###---ASTHMA CODELIST
old <- data.table(read.delim("asthma.txt", colClasses = "character", sep = ","))



#matching of the exising codes
nrow(old) #175
old <- merge(old, med_aurum, by = "medcodeid", all.x =T)

#look for the unmatched
unmatched <- old[is.na(observations)] #19 unmatched
matched <-old[!is.na(observations)]

#serach for terms
terms <- unmatched$term.x
tmp <- term_lookup(terms)
#keep the once which haven't been included yet
tmp <- tmp[!medcodeid %chin% matched$medcodeid] # 5 new found and will be added

tmp <- tmp[, list(medcodeid,term,snomedctconceptid)]
matched <- matched[,list(medcodeid, term.x,snomedctconceptid )]
matched[,term := term.x ]
matched[,term.x := NULL ]
new <- rbind(matched, tmp)

#add search results
add <- term_lookup(terms = c("asthma", "asthmatic"))
ex <- term_lookup(terms = c( all_excl, "chronic obstructive pulmonary disease", "copd",
                             "medication", "cardiac", "dormant",
                             "control step 0",
                             "asthma not disturbing",  "asthma not limiting",
                             "asthma trigger" ,"asthmahaler mist", 
                             "childhood", "breath", "cotton-dust asthma",
                             "prophylaxis",  "stripper's asthma", "silo-workers' asthma", "assessment" ,
                              "manchester triage - asthma",
                             "miners' asthma" ,"mixed asthma" ,"patient in asthma study",
                             "induced",
                             "pregnancy", "wheeze"))
add <- add[, list(medcodeid, term, snomedctconceptid)]
ex <- ex[, list(medcodeid, term, snomedctconceptid)]
add <- add[! medcodeid %chin% ex$medcodeid]

#check whether not already included
diff <- add[!medcodeid %chin% new$medcodeid] #80 additions

new[, cat := "old"]
diff[, cat := "new"]

new<- rbind(new, diff)

write_delim(new, "asthma_updated.txt")

###############################################################################
###---Diabetes
old <- data.table(read.delim("/diabetes.txt", colClasses = "character", sep = ","))
nrow(old) #765
#match exicting codes
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)


#look for the unmatched
unmatched <- old[is.na(observations)] #179 unmatched
matched <-old[!is.na(observations)]

unmatched[, observations := as.numeric(observations)]
sum(unmatched$observations)
#serach for terms
terms <- unmatched$term.x
tmp <- term_lookup(terms)
#keep the once which haven't been included yet
tmp <- tmp[!medcodeid %chin% matched$medcodeid] # 3 new found and will be added

tmp <- tmp[, list(medcodeid,term,snomedctconceptid)]
matched <- matched[,list(medcodeid, term.x,snomedctconceptid )]
matched[,term := term.x ]
matched[,term.x := NULL ]
new <- rbind(matched, tmp)


#searching for addinitional missing terms
add <- term_lookup(terms = c("diabet", "insulin", "idmm",  "dm induced", "kimmelstiel"))
ex <- term_lookup(terms = c( all_excl, 
                             "ABCD2", "CHADS2", "DTSQs", "insulin-like",
                             "Diabetology",  "pre-diabetes","igf", "insulinoma",
                             "diet", "non-diabetes", "non-insulin",
                             "shock-therapy", "shock therapy",  "prediabetes", "poisoning", 
                             "diabetologist", "hyperinsulin", "post-surgical",
                             "insipidus", "bronze", "nephrogenic", "mother", 
                             "neonatal", "insulin-shock", "non-diabetic",
                             "prevention programme", "no left", "no right", "absent",
                             "auras-af", "ineligib", "Hyperproinsulinaemia",
                            "programme", "resistance", "has been told",
                            "pregnancy", "gestational",
                            "Haemoglobin A1C", "Hba1c", "medicine", 
                            "diabetic department", "urine", "service",
                            "steroid induced", "induced by non-stereoid drugs", 
                            "drug-induced", "malnutrition"))
add <- add[, list(medcodeid, term, snomedctconceptid, observations)]
ex <- ex[, list(medcodeid, term, snomedctconceptid, observations)]
add <- add[! medcodeid %chin% ex$medcodeid]


#check whether not already included
diff <- add[!medcodeid %chin% new$medcodeid] #485 additinonal
diff[, observations := as.numeric(observations)]
 sum(diff$observations)

new[, cat := "old"]
diff[, cat := "new"]

new<- rbind(new, diff)

write_delim(new, "diabetes _updated.txt")

##############################################################################
###---chronic liver disease
old <- data.table(read.delim("CLD.txt", colClasses = "character", sep = ","))
nrow(old) #
#match exicting codes
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)

#look for the unmatched
unmatched <- old[is.na(observations)] #179 unmatched
matched <-old[!is.na(observations)]

#serach for terms
terms <- unmatched$term.x
tmp <- term_lookup(terms)
#keep the once which haven't been included yet
tmp <- tmp[!medcodeid %chin% matched$medcodeid] # 
tmp <- tmp[, list(medcodeid,term,snomedctconceptid)]
matched <- matched[,list(medcodeid, term.x,snomedctconceptid )]
matched[,term := term.x ]
matched[,term.x := NULL ]
new <- rbind(matched, tmp)

add <- term_lookup(terms = c( "chronic liver disease", "chronic hepatitis",
                "hepatitis coma","*autoimmune hepatitis",  "cirrhosis" ,
                "biliary atresia",
                "liver transplant" ))
comb <- term_lookup(c("coma", "autommune", "transplant", "varic"))
comb2 <- term_lookup(c("liver", "hepatic"))
ex <- term_lookup(terms = c(all_excl, "Viral hepatitis without hepatic coma"))

add <- add[, list(medcodeid, term, snomedctconceptid)]
comb <- comb[, list(medcodeid, term, snomedctconceptid)]
comb2 <- comb2[, list(medcodeid, term, snomedctconceptid)]
comb <- intersect(comb, comb2)
add <- rbind(add, comb)
ex <- ex[, list(medcodeid, term, snomedctconceptid)]
add <- setdiff(add, ex)

#check whether not already included
diff <- add[!medcodeid %chin% new$medcodeid] #37 additinonal


new[, cat := "old"]
diff[, cat := "new"]

new<- rbind(new, diff)


write_delim(new, "chronicliver _updated.txt")

##############################################################################
#chronic respiratory disease
old <- data.table(read.delim("chroniclung.txt", colClasses = "character", sep = ","))
nrow(old) #
#match exicting codes
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)

#look for the unmatched
unmatched <- old[is.na(observations)] #179 unmatched
matched <-old[!is.na(observations)]

#serach for terms
terms <- unmatched$term.x
tmp <- term_lookup(terms)
#keep the once which haven't been included yet
tmp <- tmp[!medcodeid %chin% matched$medcodeid] # 
tmp <- tmp[, list(medcodeid,term,snomedctconceptid)]
matched <- matched[,list(medcodeid, term.x,snomedctconceptid )] #338
matched[,term := term.x ]
matched[,term.x := NULL ]
new <- rbind(matched, tmp)

add <- term_lookup(terms = c("*chron* obstruct* airway* dis*", 
"*chron* obstruct* pulm* dis*",
"*chron* pulm* rad* dis*",
"*chron* resp* fail*", "*chron* pulm* *edema*" ,"*chron* resp* dis*",
"*chron* resp* cond* chemical fumes*","*emphysema*","*bronchiectasis*",
"*chron* bronchitis*","*bronchiolitis obliterans*",  "*obliterative bronchiolitis*",
"*pneumoconios*s*", "copd" ,"*sarcoidosis * lung*" ,"*pulm*sarcoidosis*" ,
"*pulm* fibrosis*" ,"*pulm* amyloidosis*" ,"*cystic fibrosis*" ,
"*chron* pulm* insufficienc*" ,"*rheumatoid * lung*", "*rheumatic * pneumonia*" ,
"*pulm* fibrosis*", "*fibrosis * lung*", "*cryptogenic organising pneumonia*" ,
"*cirrhosis * lung*" ,"*lung disease with *", "*interstitial lung disease*" ,
"*progressive massive fibrosis*", "drug-induced interstitial lung *",
"*asbestosis*" ,"*mucoviscidosis*" ,"*cannabinosis*" ,"*siderosis*",
"*byssinosis*", "*pneumopathy*" ,"*silicosis*", "*berylliosis*","*bagassosis*" ,
"*sequoiosis*" ,"*stannosis*" ,"*silicotic fibrosis*" ,
"*usual interstitial pneumonitis*" ,"*allergic pneumonitis*",
"*hypersensitivity pneumonitis*" ,"*fibrosing * alveolitis*" ,
"*allergic * alveolitis*","*occupational lung dis*", "*worker* lung*" ,
"*fancier* lung*","*handler* lung*", "*stripper* lung*", "*farmer* lung*",
"*washer* lung*","*transplant*lung*", "*lung*transplant*"))
ex <- term_lookup(terms = c(all_excl,
                  c("*neonat*",  "*perinat*",  "*newborn*",  "*birth*" ,
                     "*rescue pack*",  "*hepatic granulomas*" ,"*eye*" ,
                     "*ocular*", "*step down change*" ,"*preferred place*",
                     "*cystic fibrosis scr*", "*lower respiratory*",
                     "*bronchiolitis* interstitial lung disease*" ,"*o/e*" ,
                     "*heart and lung*" , "h*emosiderosis, primary" ,
                     "h*emosiderosis, acquired" ,"lung disease with diseases*",
                     "* organic dusts*", "interstitial lung disease nec",
                     "ild - interstitial lung disease" ,
                     "mediastinal emphysema" ,"emphysematous pyelonephritis" ,
                     "emphysematous pyelitis" ,"*subcutan* emphysema*" ,
                     "surgical emphysema", "*emphysematous cholecystitis" ,
                     "*emphysematous necrosis", "haemosiderosis nos",
                     "hemosiderosis" ,"*syphilis*" ,
                     "*intestine*" ,"*polynesian*" ,"tuberculous fibrosis of lung",
                     "*diabetes*" ,"*evaluation*" ,"*planned*", "*waiting list*",
                     "*transplant unit*", "*failure and rejection*",
                    "subcutan", "suborbital", "orbital", "acute emhpysema",
                    "Scar emphysema", "Traction bronchiectasis",
                    "Traction bronchiectasis", "Congenital lobar emphysema",
                    "Congenital lobar emphysema", "Bronchial atresia with segmental pulmonary emphysema")))

add <- add[, list(medcodeid, term, snomedctconceptid)]
ex <- ex[, list(medcodeid, term, snomedctconceptid)]
add <- setdiff(add, ex)

#check whether not already included
diff <- add[!medcodeid %chin% new$medcodeid] #153 additional


new[, cat := "old"]
diff[, cat := "new"]

new<- rbind(new, diff)


write_delim(new, "/chroniclung _updated.txt")

###############################################################################
#chronic kidney disease
old <- data.table(read.delim("CKD.txt", colClasses = "character", sep = ","))
nrow(old) #397
#match exicting codes
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)

#look for the unmatched
unmatched <- old[is.na(observations)] #73 unmatched
matched <-old[!is.na(observations)]

#serach for terms
terms <- unmatched$term.x
tmp <- term_lookup(terms)
#keep the once which haven't been included yet
tmp <- tmp[!medcodeid %chin% matched$medcodeid] # 
tmp <- tmp[, list(medcodeid,term,snomedctconceptid)]
matched <- matched[,list(medcodeid, term.x,snomedctconceptid )]
matched[,term := term.x ]
matched[,term.x := NULL ]
new <- rbind(matched, tmp)
add <- term_lookup(terms = c( "*chronic kidney disease* stage*","*ckd* stage*", "*chronic kidney disease* g*",
          "ckd", "*chronic*renal fail*" ,"end*stage renal failure*" ,
          "end*stage renal disease*" ,"*kidney dialysis*" ,"*renal dialysis*",
          "*haemodialysis*", "*goodpasture*" ,"*drash synd*" ,
          "*progressive*nephriti*", "*rapid*nephriti*" ,"*haemofiltration*" ,
          "*kidney recipient*" ,"*transplant*kidney*" ,"*kidney*transplant*" ,
          "*transplant*renal*", "*renal*transplant*" ))
ex <- term_lookup(terms = c(all_excl, "*acute renal failure*", "chronic kidney disease stage" ,"*abortion*",
        "*pregnancy*","*fluid*" ,"*renal service*" ,"dependence on renal dialysis",
        "*pyelonephritis*" ,"*mechanical comp*" ,"*adrenal*" ,"*discussion*" ,
        "sample*" ,"*foreign object*" ,"*amyloidosis*",
        "stage 1", "stage 2", "training at home", "maintenance at home",
        "Viral hepatitis without hepatic coma"))

add <- add[, list(medcodeid, term, snomedctconceptid)]
ex <- ex[, list(medcodeid, term, snomedctconceptid)]
add <- setdiff(add, ex)

#check whether not already included
diff <- add[!medcodeid %chin% new$medcodeid] # additional


new[, cat := "old"]
diff[, cat := "new"]

new<- rbind(new, diff)


write_delim(new, "chronickidney_updated.txt")

###############################################################################
#chronic heart disease
old <- data.table(read.delim("CHD.txt", colClasses = "character", sep = ","))
nrow(old) #1050  
#match exicting codes
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)

#look for the unmatched
unmatched <- old[is.na(observations)] #215 unmatched
matched <-old[!is.na(observations)]

#serach for terms
terms <- unmatched$term.x
tmp <- term_lookup(terms)
#keep the once which haven't been included yet
tmp <- tmp[!medcodeid %chin% matched$medcodeid] # 
tmp <- tmp[, list(medcodeid,term,snomedctconceptid)]
matched <- matched[,list(medcodeid, term.x,snomedctconceptid )]
matched[,term := term.x ]
matched[,term.x := NULL ]
new <- rbind(matched, tmp)

add <- term_lookup(terms = c( "heart disease", "overriding aorta", "heart* disease",
                              "*cardial infarction", "infaction* heart", 
                              "eisenmenger", "*cardiomypathy*", "fallot",
                              "dressler" ,"prinzmetal", "oedema* lung",
                              "heart failure", "chronic heart disease",
                              "card* transpl*", "hear failure", "angina",
                              "congentital heart"))
ex <- term_lookup(terms = c(all_excl, "streptococcal", "herpangina", 
                            "possible", "acute", "decubitus", "ludwig*",
                            "vincent*", "screen NOS", "Angina bullosa haemorrhagica",
                            "gonococcal", "Pre-existing hypertensive heart 
                            disease complicating pregnancy, childbirth and the puerperium",
                            "pregnancy", "Heart disease during pregnancy"))

add <- add[, list(medcodeid, term, snomedctconceptid)]
ex <- ex[, list(medcodeid, term, snomedctconceptid)]
add <- setdiff(add, ex)

#check whether not already included
diff <- add[!medcodeid %chin% new$medcodeid] #0 additional


new[, cat := "old"]
diff[, cat := "new"]

new<- rbind(new, diff)

write_delim(new, "chronicheart_updated.txt")

###############################################################################
#chronic neurological disease

old <- data.table(read.delim("CNS.txt", colClasses = "character", sep = ",")) #1539
old2 <- data.table(read.delim("MACE.txt", colClasses = "character", sep = ","))
#keeep stroke only
old2 <- old2[stroke == 1] #83
old <- old[, list(medcodeid, term)]
old2 <- old2[, list(medcodeid, term)]
old<- rbind(old, old2)

nrow(old) #1622
#match exicting codes
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)

#look for the unmatched
unmatched <- old[is.na(observations)] #488 unmatched
matched <-old[!is.na(observations)]

#search for terms
terms <- unmatched$term.x
tmp <- term_lookup(terms)
#keep the once which haven't been included yet
tmp <- tmp[!medcodeid %chin% matched$medcodeid] # 
tmp <- tmp[, list(medcodeid,term,snomedctconceptid)]
matched <- matched[,list(medcodeid, term.x,snomedctconceptid )]
matched[,term := term.x ]
matched[,term.x := NULL ]
new <- rbind(matched, tmp) #1268

#removing the cardiomyopahty terms
ex <- term_lookup(terms = c("cardiomypathy", "cardio"))
new <- new[, list(medcodeid, term, snomedctconceptid)]
ex <- ex[, list(medcodeid, term, snomedctconceptid)]
new <- setdiff(new, ex) #1187

add <- term_lookup(terms = c("hemiplegi*", "paraplegi*",  "diplegi*", 
"quadraplegi", "tetraplegi*",  "cerebral palsy*",  "motor neurone disease",
"ataxi*", "huntington*",  "parkinson*",  "paralysis agitans*",  "dementia*", 
"alzheimer*",  "lewy body*",  "jacob*creutzfeldt*disease*", 
"guillain*barre*syndrome*",  "poliomyelitis*", "*post*polio*", 
"multiple sclerosis*", "ms*progressive*" , "muscular atrophy*" , 
"spinal*atrophy*" , "facioscapulohumeral*atrophy*",  "multi*system*atrophy*", 
"*muscular*dystrophy*" , "*pseudohypertrophic dystrophy*",  "*distal*dystrophy*",
"myopath*",  "amyotrophy*", "motor*neuropathy*", "*idiopathic*polyneuropathy*",
"polyneuropathy*porphyria*" , "*lateral sclerosis*",  "*disseminated sclerosis*",
"concentric sclerosis*",  "tay*sach*" , "louis*bar*" , "bulbar palsy*" ,
"progressive supranuclear palsy*",  "anterior horn cell disease*" , 
"cerebral degeneration*" , "*cerebellar degeneration*",  
"spinocerebellar disease*",  "central*demyelinat*" , "demyelinat*central*", 
"cns*demyelinat*",  "demyelinat*cns*" , "disseminated demyelinat*", 
"dermato*myositis*",  "polymyositis*" , "*myoneural*" , "*myotoni*" , 
"steinert*disease*",  "thomsen*disease*",  "eulenburg*disease*" , 
"myasthenia*",  "infect*polyneuritis*" , "dejerine*sottas*disease*", 
"refsum*disease*",  "gaucher*disease*", "charcot*marie*tooth*disease*" ,
"moyamoya*disease*",  "werdnig*hoffmann*disease*",  "devic*disease*", 
"nemaline*body*disease*",  "central*core*disease*",  
"kugelberg*welander*disease*" , "hurler*disease*",  "alper*disease*",
"leigh*disease*" , "hallervorden*spatz*disease*" , 
"pelizaeus*merzbacher*disease*" , "marchiafava*bignami*" , 
"vanishing*white*matter*disease*" , "spielmeyer*vogt*disease*" , 
"batten*disease*" , "krabbe*disease*",  "niemann*pick*disease*", 
"myasthenic*syndrome*" , "reye*syndrome*",  "hurler*syndrome*" ,
"miller*fisher*syndrome*",  "shy*drager*syndrome*" , "eaton*lambert*syndrome*",
"lambert*eaton*syndrome*",  "cockayne*syndrome*",  "brown*sequard*syndrome*",
"stiff*person*syndrome*" , "roussy*levy*syndrome*",  "landau*kleffner*syndrome*",
"peho*syndrome*",  "leukoencephalopathy*",  "binswanger*encephalopathy*",
"polymyositis*",  "familial*periodic*paralysis*" , 
"paroxysmal*non*kinesigenic*dyskinesia*",  "amaurotic*familial*idiocy*" ,
"cerebral arteritis*" , "cerebral lipidoses*",  "basal ganglia*degenerat*",
"degenerat*basal ganglia*",  "spinal*degenerat*" , "degenerat*spinal*",
"striatonigral degeneration*", "coproporphyria*" , 
"cerebral amyloid angiopathy*" ,"progressive supranuclear ophthalmoplegia*",
"gangliosidosis*" , "myoclonica*",  "subacute sclerosing panencephalitis*",
"necrotizing myelitis*" ,  "*neuroferritinopathy*", #add stroke codes
"stroke", "cerebrovascular disease*", "stenosis* *cerebral arter*",
"lacunar syndrome", "occlusion* cerebral arter*", "brainstem infarction",
"cerebral ischaemia", "infarction* cerebral", "CVA", "cerebral infarction",
"*cerebral haemorrhage", "thrombosis* sinus", "sinus thrombosis",
"cerebral thrombosis", "cerebral* embolism", "meduallary syndrome", 
"wallenberg syndrome"))

stroke1 <- term_lookup(terms = c("basilar", "middle cerebral",
                                 "anterior cerebral", "posterior cerebral",
                                 "other cerebral", "precerebral", "cereberllar",
                                 "brainstem", "lacunar", "sinus", "thalam",
                                 "basal ganglion"))
stroke2 <- term_lookup(terms = c("infarction", "occlusion", "embolism",
                                 "stroke", "insufficiency", "occluded", "thombosis",
                                 "haemorrhage"))
stroke1 <- stroke1[, list(medcodeid, term, snomedctconceptid)]
stroke2 <- stroke2[, list(medcodeid, term, snomedctconceptid)]
add1 <- intersect(stroke1, stroke2)


ex <- term_lookup(terms = c(all_excl, "contact* exposure*polio*",
"tetanus*polio*vacc*",  "[v]poliomyelitis vaccination",
"adverse reaction*polio*vacc*", "*vacc*contraindicated*" , "ant*parkinson drug*",
"poison*",  "acc* pois*",  "screen*", "adverse react*", "*advers effect*" ,
"cardiomyopath*",   "wolff*",  "suspected*",  "monitor*",   "*drugs band*",
"drugs used*" , "rating scale*",  "hysterical*",  "carer*",  "*carrier of*", 
"stenosis*",  "spinal facet joint*",  "level*", "refer*", "seen by*" ,
"immuni*ation*",  "immunised*" , "migraine*",  "live attenuated*", 
"myotonine chloride*",  "neonatal*" , "signpost*", "test*",  "at risk of*" ,
"not indicated*",  "cause of death*", "nhs hlth chck rais awareness*", 
"assessment * dementia*", "local alzheimer's society involved", 
"link worker*",  "case finding*",   "dementia assessment", 
"mental * behav dis*",  "myotonic pupil" , "diabet*", "urocoproporphyria" ,
"myoneuralgia" , "vaccine","vaccination",  "tool", "pseudodementia",
"Mental & behav dis", "Mental and behav dis", "urine", "jerks",
"drug therapy", "in remission", "drug induced",
"epilepsy", "seizure", "immunisation", "tetanus", "dialysis",
"prevention", "admission to", "heat", "sunstroke", 
"ataxic", " Best corrected visual acuity", "CVA tenderness", "cardiomyopathy",
"Presenile dementia associated with AIDS"))

add <- add[, list(medcodeid, term, snomedctconceptid)]
add <- rbind(add, add1)
ex <- ex[, list(medcodeid, term, snomedctconceptid)]
add <- setdiff(add, ex)

#check whether not already included
diff <- add[!medcodeid %chin% new$medcodeid] #244 additional

new[, cat := "old"]
diff[, cat := "new"]

new<- rbind(new, diff)

write_delim(new, "CNS_updated.txt")


################################################################################
#Asplenia
old <- data.table(read.delim("asplenia.txt", colClasses = "character", sep = ","))
nrow(old) #170
#match exicting codes
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)

#look for the unmatched
unmatched <- old[is.na(observations)] ##67 unmatched
matched <-old[!is.na(observations)]

#serach for terms
terms <- unmatched$term.x
tmp <- term_lookup(terms)
#keep the once which haven't been included yet
tmp <- tmp[!medcodeid %chin% matched$medcodeid] # 
tmp <- tmp[, list(medcodeid,term,snomedctconceptid)]
matched <- matched[,list(medcodeid, term.x,snomedctconceptid )]
matched[,term := term.x ]
matched[,term.x := NULL ]
new <- rbind(matched, tmp)

add <- term_lookup(terms = c("sickle cell", "sickle-cell", "sprue", "gluten enteropathy",
                             "hemoglobin ss disease", "coeliac", "asplenia",
                             "thalassemia", "mediterranean anemia", "steatorrhea",
                             "gluten intolerance", "gee-herter"))
ex <- term_lookup(terms = c(all_excl, "screen", "artery", "plexus", "angiography",
                            "trait", "injury", "nervous", "axis", "nerve"))

add <- add[, list(medcodeid, term, snomedctconceptid)]
ex <- ex[, list(medcodeid, term, snomedctconceptid)]
add <- setdiff(add, ex)

#check whether not already included
diff <- add[!medcodeid %chin% new$medcodeid] #26 additional

new[, cat := "old"]
diff[, cat := "new"]

new<- rbind(new, diff)

write_delim(new, "Asplenia_updated.txt")
                             

###############################################################################
#Morbid Obesity
old <- data.table(read.delim("BMI_HH.txt", colClasses = "character", sep = "\t"))
nrow(old) #
#match exicting codes
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)

#look for the unmatched
unmatched <- old[is.na(observations)] #0 unmatched
matched <-old[!is.na(observations)] #58

#search
add <- term_lookup(terms = c("Body mass index",
                             "weight monitoring",
                             "baseline weight",
                             "reported weight",
                             "weight gain", "weight *creasing",
                             "weight static", "standing height", "body weight",
                             "weight", "height"
                             ))
ex <- term_lookup(terms = c("score", "child body mass",
                            "down syndrome", "pregnancy", "fetal", "infant",
                            "did not attend", "unsuitable", "reason",
                            "maternal", "creatinin", "child",
                            "education", "interdialytic",
                            "preoccupation", "underestimates", "dry",
                            "diet", "history", "h/o", "fundal", "fundus", "uterus",
                            "waist to height ratio",
                            "weight bearing", "birth", "baby", "placenta",
                            "predicted", "parental",
                            "down's syndrome", "discussed", "advised", "advice",
                            "target",  "management plan",
                            "intervention", "risk to health", "programme",
                            "screening", "insertion", "renewal",
                            "referral", "fixation", "protein-calorie", "growth",
                            "7PCL", "7-point checklist", "molecular",
                            "declined", "eye", "attempted", "group session",
                            "non-weight-bearing", "weight management", "referral",
                            "referred", "follow-up", "in the past",
                            "signposting", "fall", "injury", "ideal", "premature",
                            "weightless", "work", "limitation status",
                            "rescinded", "sitting", "prolonged stay", "transfer",
                            "weight-bear", "actions", "problem", "diffusion",
                            "weighted", "fear", "has grown", "perception", 
                            "heightened", "weightlifting", "jumping",
                            "knee", "step", "footwear", "sample",
                            "sweat", "calculus", "wants to",
                            "clinic", "not done", "drug therapy",
                            "oedema", "date", "not grown", "manage"))

add <- add[, list(medcodeid, term, snomedctconceptid)]
ex <- ex[, list(medcodeid, term, snomedctconceptid)]
add <- add[!medcodeid %chin% ex$medcodeid]

#check whether not already included
diff <- add[!medcodeid %chin% matched$medcodeid] #26 additional


diff[, cat := "new"]

matched[, term := term.x]
matched <- matched[, list(medcodeid, term, snomedctconceptid)]
matched[, cat := "old"]

new<- rbind(matched, diff)

write_delim(new, "BMI_updated.txt")


##################################################################################
#updating the flu vaccine codes
old <- data.table(read.delim("Aurum_flu_vacc_med.tsv"))
old_prod <- data.table(read.delim("/Aurum_flu_vacc_prod.tsv"))
nrow(old) #153
#match exicting codes
old[, medcodeid := as.character(medcodeid)]
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)

#look for the unmatched
unmatched <- old[is.na(observations)] #20 unmatched
matched <-old[!is.na(observations)] #133

#serach for terms
terms <- unmatched$term.x
tmp <- term_lookup(terms)
#keep the ones which haven't been included yet
tmp <- tmp[!medcodeid %chin% matched$medcodeid] # 
tmp <- tmp[, list(medcodeid,term,snomedctconceptid)]
matched <- matched[,list(medcodeid, term.x,snomedctconceptid )]
matched[,term := term.x ]
matched[,term.x := NULL ]
new <- rbind(matched, tmp) #4 additional red

add1<- term_lookup(terms = c("Fluad", "influvac", "Flublok", "GSK Flu D-QIV",
                             "fluarix", "fluzone", "optaflu", "fluvirin", 
                             "mastaflu", "flucelvax", "viroflu", "pandemrix", 
                             " fluenz ", "flumist"))
add2 <- term_lookup(terms = c("influenza", "flu"))
add3 <- term_lookup(terms = c("vaccine", "vaccination", "jab"))

excl <- term_lookup(terms = c("at risk", "antibody", "symptom", "priority",
                              "haemophilus", "assay", "detection", "parainfluenza",
                              "present", "serolgy", "avian", "conctact", "advice",
                              "telephone", "text", "letter", "invitation",
                              "reason for", "swine", "influenza with",
                              "due to", "needed", "requested", "education",
                              "not indicated", "clinical trial", "primed subject",
                              "missed last year", "appointment booked"
                              ))

add4 <- intersect(add2, add3)
add1 <- setdiff(add1, excl)
add4 <- setdiff(add4, excl)

add <- rbind(add1, add4)
add <- add[, list(medcodeid, term, snomedctconceptid)]

#check whether not already included
diff <- add[!medcodeid %chin% new$medcodeid] #26 additional

new[, cat := "old"]
diff[, cat := "new"]

new<- rbind(new, diff)

write_delim(new, "flu_med_updated.txt")

###add the prod codes
old_prod <- data.table(read.delim("Aurum_flu_vacc_prod.tsv"))

#match exicting codes
old_prod[, prodcodeid := as.character(prodcodeid)]
old_prod <- merge(old_prod, prod_aurum, by = "prodcodeid", all.x = T) #all matched

#earch for the prod codes
add<- prod_lookup(terms = c("Fluad", "influvac", "Flublok", "GSK Flu D-QIV",
                             "fluarix", "fluzone", "optaflu", "fluvirin", 
                             "mastaflu", "flucelvax", "viroflu", "pandemrix", 
                             " fluenz ", "flumist", "influenza"))
excl <- prod_lookup(terms = c("Common cold", "tablets", "haemophilus"))
add <- setdiff(add, excl)
add <- data.table(add[, c("prodcodeid", "termfromemis")])

diff <- add[!prodcodeid %chin% old_prod$prodcodeid] #26 additional
diff <- data.table(diff[, c("prodcodeid", "termfromemis")])

old_prod <- data.table(old_prod[, c("prodcodeid", "termfromemis")])
old_prod[, cat := "old"]
diff[, cat := "new"]

new<- rbind(old_prod, diff)

write_delim(new, "flu_prod_updated.txt")


###############################################################################
# Insulin use

old <- data.table(readxl::read_excel("Insulin.xlsx",
                  sheet = "prodcodes_insulin"))
nrow(old) #229
old[, prodcodeid := as.character(ProdCodeId)]
old <- merge(old, prod_aurum, by = "prodcodeid", all.x = T) 
nrow(old[is.na(insulin)]) #no missing products

#search for additional terms
add<- data.table(prod_lookup(terms = c("insulin", "insuline")))
add <- add[drugsubstancename != ""]
add <- data.table(add[, c("prodcodeid", "termfromemis")])

diff <- add[!prodcodeid %chin% old$prodcodeid] #7 additional
diff <- data.table(diff[, c("prodcodeid", "termfromemis")])

old <- data.table(old[, c("prodcodeid", "termfromemis")])
old[, cat := "old"]
diff[, cat := "new"]

new<- rbind(old, diff)
write_delim(new, "insulin_prod_updated.txt")


#Hb1AC
old <- data.table(readxl::read_excel("Aurum_HbA1c_codes.xlsx", 
                                     sheet ="Codes to extract"))
old[, medcodeid:= as.character(MedCodeId)]

old <- merge(old, med_aurum, by = "medcodeid", all.x = T)

#look for the unmatched
unmatched <- old[is.na(observations)] #0 unmatched
matched <-old[!is.na(observations)] #33

#search for terms
add<- term_lookup(terms = c("Hba1c", "haemoglobin a1c", "glycosylated haemoglobin",
                            "hb.a1c", "glycated haemoglobin", "hb a1c"))
excl <- term_lookup(terms = c("test request", "information"))
add <- add[!medcodeid %chin% excl$medcodeid]
diff <- add[!medcodeid %chin% old$medcodeid] 

diff <- data.table(diff[, c("medcodeid", "term")])
matched <- data.table(matched[, c("medcodeid", "term")])
matched[, cat := "old"]
diff[, cat := "new"]

new<- rbind(matched, diff)

write_delim(new, "hba1c_updated.txt")


#diabetic retinopathy

old <- data.table(readxl::read_excel("diabetic_retinopathy.xlsx",
                                     sheet = "Codes_extract_retino"))
nrow(old)#187
#match existing codes
old[, medcodeid := as.character(MedCodeId)]
old <- old[, list( medcodeid, Term)]
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)
#look for the unmatched
unmatched <- old[is.na(observations)] #0 unmatched
matched <-old[!is.na(observations)] #187  

#search for additional terms
add<- term_lookup(terms = c("retinopathy", "macular oedema", "maculopathy",
                            "detachment of retina", "retinal disease", 
                            "diabetic eye disease", "retinitis proliferans",
                            "diabates + eye"
                            ))
excl <- term_lookup(terms = c(all_excl, "test request", "information", "absent", 
                              "no diabetic",
                              "no retinopathy", "no right", "no left", "no maculopathy",
                              "oedema drugs", "extraction", "screen done", "purtscher",
                              "Atherosclerotic","Arterosclerotic", "atherosclerosis", 
                              "Atheroscleritic","Acute zonal occult outer retinopathy",
                              "renal retinopathy", "hypertensive",
                               "venostasis", "toxic", "cellophane","Arteriosclerotic",
                              "solar", "secondary", "nuclear", "cataract",
                              "reintal vein occlusion", "bull's", "chloroquine",
                              "cystoid", "hereditary", "HIV", "melanoma", "MLCRD",
                              "photic", "postoperative", "radiation", "quinine",
                              "rubella", "sickle cell", "valsalva", "traumatic",
                              "venous stasis", "vein occlusion", 
                              "central serous retinopathy", "dome-shaped",
                              "central serous", "autoimmune"
                              ))
add <- add[!medcodeid %chin% excl$medcodeid]
diff <- add[!medcodeid %chin% old$medcodeid] 

diff <- data.table(diff[, c("medcodeid", "term")])
matched <- data.table(matched[, c("medcodeid", "term")])
matched[, cat := "old"]
diff[, cat := "new"]

new<- rbind(matched, diff)

write_delim(new, "retinopathy_updated.txt")


################################################################################
#Immunisuppression
old <- data.table(read.delim("codelist_immunosuppresion_medical_aurum.txt"))
nrow(old) #5039
#match existing codes
old[, medcodeid := as.character(medcodeid)]
old <- old[, list(term, immuno_cat, risk.level, medcodeid)]
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)

#look for the unmatched
unmatched <- old[is.na(observations)] #316 unmatched
matched <-old[!is.na(observations)] #4723

#serach for terms
terms <- unmatched$term.x
tmp <- term_lookup(terms)
#keep the once which haven't been included yet
tmp <- tmp[!medcodeid %chin% matched$medcodeid] # 
tmp <- tmp[, list(medcodeid,term,snomedctconceptid)]
matched <- matched[,list(medcodeid, term.x,snomedctconceptid )]
matched[,term := term.x ]
matched[,term.x := NULL ]
new <- rbind(matched, tmp) #4 additional red

write_delim(new, "immuno_med_updated.txt")
###############################################################################
#updating ethnicity list
old <- data.table(read.delim("codelist_ethnicity_aurum.txt"))
nrow(old) #280
#match existing codes
old[, medcodeid := as.character(medcodeid)]
old <- old[, list(medcodeid, term)]
old <- merge(old, med_aurum, by = "medcodeid", all.x = T)
#look for the unmatched
unmatched <- old[is.na(observations)] #0 unmatched
matched <-old[!is.na(observations)] #280 

#search for terms
terms <- matched$term.x
tmp <- term_lookup(terms)
tmp <- tmp[!medcodeid %chin% matched$medcodeid] # no updates needed
