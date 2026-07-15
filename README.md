# Influenza_uptake_England_public


This Github repository contains the analysis code to analyse the influenza uptake by age group and underlying clinical risk group between the years 2019-2024 in England. 
This analysis was conducted using the June 2024 build from CPRD Aurum (https://www.cprd.com/doi/cprd-aurum-june-2024-dataset).

## Installation
Clone/download this project onto your machine.

The following R packages are required to run the code:

```
* library(data.table)
* library(haven)
* library(arrow)
* library(janitor)
* library(lubridate)
* library(ggplot2)
* library(cli)
* library(vroom)
* library(cowplot)
* library(multiwayvcov)
```
and can be installed in R by running:
```R
install.packages(c( 'arrow',   'ggplot2', 'data.table', 'cowplot', 'janitor',
'lubridate'. 'cli', 'vroom', 'multiwaycov'))

```

## Running the code

The contains different folders for different parts of the analysis in the /R_scripts folder
* data_cleaning
* analysis_age_difference
* analysis_liver
* Multimorbidity_stata

## R_scripts/data_cleaning
This folder contains all the code to clean the raw data from the clinical practice research data link using "define"-files. It created the study cohorts for each influenza season and creates all covariates of interest.

## R_scripts/age_difference
This folder includes the analysis to investigate differences in vaccine uptake by age groups 40-49, 50-64 and 65-69 years in individuals in a clinical risk group for influenza. The eligibility for the influenza vaccine was expanded in the seasons 2020/21, 2021/22 and 2022/23 to everyone above the age of 50 years.

## R_scripts/analysis_liver
This folder includes the analysis to investigate differences in vaccine uptake
by severity of chronic liver disease, comparing severity in general and aetiology
of chronic liver disease during the influenza seasons 2019/20-2023/24.

## R_scripts/Multimorbidity_stata
This folder includes the analysis to investigate differences in vaccine uptake by 
multimorbidity and severity of diabetes during the influenza seasons 2019/20-2023/24. Please note, that the main analysis was carried out in STATA
with an initial script converting the R files from the data cleaning process into
STATA files.  


## Figures
Figure for the analysis of uptake comparing age groups across different influenza seasons with and without expanded age eligiblity can be found in the following script.
```
source('/R_scripts/analysis_age_difference/16_data_visualisation.Rmd')

```


