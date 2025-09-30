library(tabulapdf)
library(here)
library(dplyr)
library(openxlsx)
library(tibble)
library(tidyr)

pdf_file17 <- here("Data/Air Quality ALL PARAMETERS 2017.pdf")

pdf_tables17 <- extract_tables(pdf_file17)

#co data
CO_table_17 <- pdf_tables17[[1]]

#removing empty rows/columns
CO_table_17 <- CO_table_17[-c(1,2,4,5,7), -c(2,3,6,7,17)]

#rename cols
colnames(CO_table_17)[1] <- "Site ID"
colnames(CO_table_17)[2] <- "City"
colnames(CO_table_17)[3] <- "County"
colnames(CO_table_17)[4] <- "Meth"
colnames(CO_table_17)[5] <- "# Obs"
colnames(CO_table_17)[6] <- "1st Max 1-Hr"
colnames(CO_table_17)[7] <- "2nd Max 1-Hr"
colnames(CO_table_17)[8] <- "Obs >1Hr STD"
colnames(CO_table_17)[9] <- "1st Max 8-Hr"
colnames(CO_table_17)[10] <- "2nd Max 8-Hr"
colnames(CO_table_17)[11] <- "Obs >8Hr STD"
colnames(CO_table_17)[12] <- "Cert and Eval"

#add year and pollutant columns
CO_table_17$Year <- c(2017)
CO_table_17$Pollutant <- c("Carbon Monoxide")


#SO2 data - not read in from pdf. Use 19 framework and manually enter
SO2_table_17 <- SO2_table_19[-c(1:6),]
SO2_table_17[1,] <- list("49-035-3006","Salt Lake","Salt Lake","560","6766","3","3.9","3.5","3.3","1.9","1.9","0",2017,"Sulfur Dioxide")

#no2 data 
NO2_table1_17 <- pdf_tables17[[2]]
NO2_table2_17 <- pdf_tables17[[3]]

no2_table_17 <- merge(NO2_table1_17, NO2_table2_17, all = TRUE)

#remove empty rows/cols
no2_table_17 <- no2_table_17[-c(16:40), -c(2,3,6,7,15)]

#rename cols
colnames(no2_table_17)[1] <- "Site ID"
colnames(no2_table_17)[2] <- "City"
colnames(no2_table_17)[3] <- "County"
colnames(no2_table_17)[4] <- "Meth"
colnames(no2_table_17)[5] <- "Comp Qtrs"
colnames(no2_table_17)[6] <- "1st Max 1-Hr"
colnames(no2_table_17)[7] <- "2nd Max 1-Hr"
colnames(no2_table_17)[8] <- "98th Pctl 1-Hr"
colnames(no2_table_17)[9] <- "Obs"
colnames(no2_table_17)[10] <- "Pct Comp"

#add year and pollutant cols
no2_table_17$Year <- c(2017)
no2_table_17$Pollutant <- c("Nitrogen Dioxide")



#ozone 1hr data
ozone1_table1_17 <- pdf_tables17[[4]]
ozone1_table2_17 <- pdf_tables17[[5]]

ozone1_table_17 <- merge(ozone1_table1_17, ozone1_table2_17, all = TRUE)

#remove empty rows/cols
ozone1_table_17 <- ozone1_table_17[-c(23:60), -c(2,3,6,7,18)]

#rename cols
colnames(ozone1_table_17)[1] <- "Site ID"
colnames(ozone1_table_17)[2] <- "City"
colnames(ozone1_table_17)[3] <- "County"
colnames(ozone1_table_17)[4] <- "Meth"
colnames(ozone1_table_17)[5] <- "Valid Days Meas"
colnames(ozone1_table_17)[6] <- "Num Days Req"
colnames(ozone1_table_17)[7] <- "1st Max 1-Hr"
colnames(ozone1_table_17)[8] <- "2nd Max 1-Hr"
colnames(ozone1_table_17)[9] <- "3rd Max 1-Hr"
colnames(ozone1_table_17)[10] <- "4th Max 1-Hr"
colnames(ozone1_table_17)[11] <- "Day Max> STD"
colnames(ozone1_table_17)[12] <- "Est Days> STD"
colnames(ozone1_table_17)[13] <- "Miss Days< STD"

#add year and pollutant cols
ozone1_table_17$Year <- c(2017)
ozone1_table_17$Pollutant <- c("Ozone")


#ozone 8hr data
ozone8_table1_17 <- pdf_tables17[[6]]
ozone8_table2_17 <- pdf_tables17[[7]]

ozone8_table_17 <- merge(ozone8_table1_17, ozone8_table2_17, all = TRUE)

#remove empty rows cols
ozone8_table_17 <- ozone8_table_17[-c(23:59), -c(2,3,6,7,17)]

#renaming columns
colnames(ozone8_table_17)[1] <- "Site ID"
colnames(ozone8_table_17)[2] <- "City"
colnames(ozone8_table_17)[3] <- "County"
colnames(ozone8_table_17)[4] <- "Meth"
colnames(ozone8_table_17)[5] <- "%Obs"
colnames(ozone8_table_17)[6] <- "Valid Days Meas"
colnames(ozone8_table_17)[7] <- "Num Days Req"
colnames(ozone8_table_17)[8] <- "1st Max 8-Hr"
colnames(ozone8_table_17)[9] <- "2nd Max 8-Hr"
colnames(ozone8_table_17)[10] <- "3rd Max 8-Hr"
colnames(ozone8_table_17)[11] <- "4th Max 8-Hr"
colnames(ozone8_table_17)[12] <- "Day Max> STD"

#add year and pollutant cols
ozone8_table_17$Year <- c(2017)
ozone8_table_17$Pollutant <- c("Ozone")


#pm10
pm10_table_17 <- pdf_tables17[[8]]

#remove empty rows/cols
pm10_table_17 <- pm10_table_17[-c(1,2,4,6,8,9,10,12,13,15,16,17,19,21,22,24,25,27,28),-c(2,3,6,7,17,18)]


#renaming columns
colnames(pm10_table_17)[1] <- "Site ID"
colnames(pm10_table_17)[2] <- "City"
colnames(pm10_table_17)[3] <- "County"
colnames(pm10_table_17)[4] <- "Meth"
colnames(pm10_table_17)[5] <- "#Obs"
colnames(pm10_table_17)[6] <- "Num Req"
colnames(pm10_table_17)[7] <- "Valid Days"
colnames(pm10_table_17)[8] <- "%Obs"
colnames(pm10_table_17)[9] <- "1st Max"
colnames(pm10_table_17)[10] <- "2nd Max"
colnames(pm10_table_17)[11] <- "3rd Max"
colnames(pm10_table_17)[12] <- "FourthMax"

#separate last col
pm10_table_17 <- separate(pm10_table_17, FourthMax, c("4th Max", "Day Max> STD", "Est Days> STD"), sep = " ")

#add year and pollutant columns
pm10_table_17$Year <- c(2017)
pm10_table_17$Pollutant <- c("PM10")




#pm2.5 data
pm25_table1_17 <- pdf_tables17[[9]]
pm25_table2_17 <- pdf_tables17[[10]]
pm25_table3_17 <- pdf_tables17[[11]]

pm25_table_17 <- merge(pm25_table1_17, pm25_table2_17, all = TRUE)
pm25_table_17 <- merge(pm25_table_17, pm25_table3_17, all = TRUE)

#delete empty rows cols
pm25_table_17 <- pm25_table_17[-c(32:85), -c(2,3,6,7,16,17)]

#rename cols
colnames(pm25_table_17)[1] <- "Site ID"
colnames(pm25_table_17)[2] <- "City"
colnames(pm25_table_17)[3] <- "County"
colnames(pm25_table_17)[4] <- "Meth"
colnames(pm25_table_17)[5] <- "Num Cred Days"
colnames(pm25_table_17)[6] <- "1st Max"
colnames(pm25_table_17)[7] <- "2nd Max"
colnames(pm25_table_17)[8] <- "3rd Max"
colnames(pm25_table_17)[9] <- "4th Max"
colnames(pm25_table_17)[10] <- "98th Percentile Value"
colnames(pm25_table_17)[11] <- "WTD Arith Mean"

#add year and pollutant cols
pm25_table_17$Year <- c(2017)
pm25_table_17$Pollutant <- c("PM2.5")