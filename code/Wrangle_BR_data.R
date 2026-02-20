
# date: 20/02/2026
# author: VB
# desc: script to process Beyond Restoration baseline survey data

### packages -------------------------------------------------------------------

library(tidyverse)
library(sf)

### directories ----------------------------------------------------------------

wd <- "~/R/Data-Analysis/Beyond_Restoration"
dirData <- paste0(wd,"/data-raw/")
dirScratch <- paste0(wd,"/data-scratch/")
dirOut <- paste0(wd,"/data-out/")
dirFigs <- paste0(wd,"/figures/")

### read in data ---------------------------------------------------------------

dfData<- tibble(read.csv(paste0(dirData,"beyond_restoration_baseline_raw.csv")))
dfData

# replace NAs
dfData <- dfData |> mutate(across(everything(), ~replace_na(., 0)))
