library(tabulapdf)
library(here)
library(dplyr)
library(openxlsx)
library(tibble)
library(tidyr)

pdf_file19 <- here("Data/Air Quality ALL PARAMETERS 2019.pdf")

pdf_tables19 <- extract_tables(pdf_file19)

#co data
CO_table_19 <- pdf_tables19[[1]]

#removing empty rows/columns
CO_table_19 <- CO_table_19[-c(1,2,4,6,7,9,13,15,16,18,19), -c(2,3,6,7,17)]

#rename cols
colnames(CO_table_19)[1] <- "Site ID"
colnames(CO_table_19)[2] <- "City"
colnames(CO_table_19)[3] <- "County"
colnames(CO_table_19)[4] <- "Meth"
colnames(CO_table_19)[5] <- "# Obs"
colnames(CO_table_19)[6] <- "1st Max 1-Hr"
colnames(CO_table_19)[7] <- "2nd Max 1-Hr"
colnames(CO_table_19)[8] <- "Obs >1Hr STD"
colnames(CO_table_19)[9] <- "1st Max 8-Hr"
colnames(CO_table_19)[10] <- "2nd Max 8-Hr"
colnames(CO_table_19)[11] <- "Obs >8Hr STD"
colnames(CO_table_19)[12] <- "Cert and Eval"

#add year and pollutant columns
CO_table_19$Year <- c(2019)
CO_table_19$Pollutant <- c("Carbon Monoxide")


#SO2 data
SO2_table_19 <- pdf_tables19[[2]]

#remove empty rows/cols
SO2_table_19 <- SO2_table_19[-c(1,2,4,6,8,9,10,12,14), -c(2,3,6,7,16)]

#rename cols
colnames(SO2_table_19)[1] <- "Site ID"
colnames(SO2_table_19)[2] <- "City"
colnames(SO2_table_19)[3] <- "County"
colnames(SO2_table_19)[4] <- "Meth"
colnames(SO2_table_19)[5] <- "Comp Qtrs"
colnames(SO2_table_19)[6] <- "1st Max 1-Hr"
colnames(SO2_table_19)[7] <- "2nd Max 1-Hr"
colnames(SO2_table_19)[8] <- "99th Pctl 1-Hr"
colnames(SO2_table_19)[9] <- "1st Max 24-Hr"
colnames(SO2_table_19)[10] <- "2nd Max 24-Hr"
colnames(SO2_table_19)[11] <- "Days >24Hr STD"

#separate meth/obs cols
SO2_table_19 <- separate(SO2_table_19, Meth, c("Meth", "Obs"), sep = " ")

#add year and pollutant columns
SO2_table_19$Year <- c(2019)
SO2_table_19$Pollutant <- c("Sulfur Dioxide")


#no2 data 
NO2_table1_19 <- pdf_tables19[[3]]
NO2_table2_19 <- pdf_tables19[[4]]

no2_table_19 <- merge(NO2_table1_19, NO2_table2_19, all = TRUE)

#remove empty rows/cols
no2_table_19 <- no2_table_19[-c(27:64), -c(2,3,6,7,15)]

#rename cols
colnames(no2_table_19)[1] <- "Site ID"
colnames(no2_table_19)[2] <- "City"
colnames(no2_table_19)[3] <- "County"
colnames(no2_table_19)[4] <- "Meth"
colnames(no2_table_19)[5] <- "Comp Qtrs"
colnames(no2_table_19)[6] <- "1st Max 1-Hr"
colnames(no2_table_19)[7] <- "2nd Max 1-Hr"
colnames(no2_table_19)[8] <- "98th Pctl 1-Hr"
colnames(no2_table_19)[9] <- "Obs"
colnames(no2_table_19)[10] <- "Pct Comp"

#add missing rows
no2_table_19[27,] <- c("49-057-1003", "Harrisville", "Weber", "099", "3","47.6", "47.6", "44.4", "7138", "81")

#add year and pollutant cols
no2_table_19$Year <- c(2019)
no2_table_19$Pollutant <- c("Nitrogen Dioxide")



#ozone 1hr data
ozone1_table1_19 <- pdf_tables19[[5]]
ozone1_table2_19 <- pdf_tables19[[6]]
ozone1_table3_19 <- pdf_tables19[[7]]

ozone1_table_19 <- merge(ozone1_table1_19, ozone1_table2_19, all = TRUE)
ozone1_table_19 <- merge(ozone1_table_19, ozone1_table3_19, all = TRUE)

#remove empty rows/cols
ozone1_table_19 <- ozone1_table_19[-c(31:71), -c(2,3,6,7,18)]

#rename cols
colnames(ozone1_table_19)[1] <- "Site ID"
colnames(ozone1_table_19)[2] <- "City"
colnames(ozone1_table_19)[3] <- "County"
colnames(ozone1_table_19)[4] <- "Meth"
colnames(ozone1_table_19)[5] <- "Valid Days Meas"
colnames(ozone1_table_19)[6] <- "Num Days Req"
colnames(ozone1_table_19)[7] <- "1st Max 1-Hr"
colnames(ozone1_table_19)[8] <- "2nd Max 1-Hr"
colnames(ozone1_table_19)[9] <- "3rd Max 1-Hr"
colnames(ozone1_table_19)[10] <- "4th Max 1-Hr"
colnames(ozone1_table_19)[11] <- "Day Max> STD"
colnames(ozone1_table_19)[12] <- "Est Days> STD"
colnames(ozone1_table_19)[13] <- "Miss Days< STD"

#add year and pollutant cols
ozone1_table_19$Year <- c(2019)
ozone1_table_19$Pollutant <- c("Ozone")


#ozone 8hr data
ozone8_table1_19 <- pdf_tables19[[8]]
ozone8_table2_19 <- pdf_tables19[[9]]
ozone8_table3_19 <- pdf_tables19[[10]]

ozone8_table_19 <- merge(ozone8_table1_19, ozone8_table2_19, all = TRUE)
ozone8_table_19 <- merge(ozone8_table_19, ozone8_table3_19, all = TRUE)

#remove empty rows cols
ozone8_table_19 <- ozone8_table_19[-c(31:71), -c(2,3,6,7,17)]

#renaming columns
colnames(ozone8_table_19)[1] <- "Site ID"
colnames(ozone8_table_19)[2] <- "City"
colnames(ozone8_table_19)[3] <- "County"
colnames(ozone8_table_19)[4] <- "Meth"
colnames(ozone8_table_19)[5] <- "%Obs"
colnames(ozone8_table_19)[6] <- "Valid Days Meas"
colnames(ozone8_table_19)[7] <- "Num Days Req"
colnames(ozone8_table_19)[8] <- "1st Max 8-Hr"
colnames(ozone8_table_19)[9] <- "2nd Max 8-Hr"
colnames(ozone8_table_19)[10] <- "3rd Max 8-Hr"
colnames(ozone8_table_19)[11] <- "4th Max 8-Hr"
colnames(ozone8_table_19)[12] <- "Day Max> STD"

#add year and pollutant cols
ozone8_table_19$Year <- c(2019)
ozone8_table_19$Pollutant <- c("Ozone")


#pm10
pm10_table_19 <- pdf_tables19[[11]]

#remove empty rows/cols
pm10_table_19 <- pm10_table_19[-c(1,2,4,6,8,9,10,12,14,15,16,18,20,22,23,25,26),-c(2,3,6,7,17,18)]

#renaming columns
colnames(pm10_table_19)[1] <- "Site ID"
colnames(pm10_table_19)[2] <- "City"
colnames(pm10_table_19)[3] <- "County"
colnames(pm10_table_19)[4] <- "Meth"
colnames(pm10_table_19)[5] <- "#Obs"
colnames(pm10_table_19)[6] <- "Num Req"
colnames(pm10_table_19)[7] <- "Valid Days"
colnames(pm10_table_19)[8] <- "%Obs"
colnames(pm10_table_19)[9] <- "1st Max"
colnames(pm10_table_19)[10] <- "2nd Max"
colnames(pm10_table_19)[11] <- "3rd Max"
colnames(pm10_table_19)[12] <- "FourthMax"

#separate last col
pm10_table_19 <- separate(pm10_table_19, FourthMax, c("4th Max", "Day Max> STD", "Est Days> STD"), sep = " ")

#add year and pollutant columns
pm10_table_19$Year <- c(2019)
pm10_table_19$Pollutant <- c("PM10")




#pm2.5 data
pm25_table1_19 <- pdf_tables19[[12]]
pm25_table2_19 <- pdf_tables19[[13]]
pm25_table3_19 <- pdf_tables19[[14]]

pm25_table_19 <- merge(pm25_table1_19, pm25_table2_19, all = TRUE)
pm25_table_19 <- merge(pm25_table_19, pm25_table3_19, all = TRUE)

#delete empty rows cols
pm25_table_19 <- pm25_table_19[-c(36:95), -c(2,3,6,7,16,17)]

#rename cols
colnames(pm25_table_19)[1] <- "Site ID"
colnames(pm25_table_19)[2] <- "City"
colnames(pm25_table_19)[3] <- "County"
colnames(pm25_table_19)[4] <- "Meth"
colnames(pm25_table_19)[5] <- "Num Cred Days"
colnames(pm25_table_19)[6] <- "1st Max"
colnames(pm25_table_19)[7] <- "2nd Max"
colnames(pm25_table_19)[8] <- "3rd Max"
colnames(pm25_table_19)[9] <- "4th Max"
colnames(pm25_table_19)[10] <- "98th Percentile Value"
colnames(pm25_table_19)[11] <- "WTD Arith Mean"

#add missing rows
pm25_table_19[36,] <- c("49-057-1003", "Harrisville", "Weber","145","125","32.6","32.4","26.8","25.5","26.8","6.30*")
pm25_table_19[37,] <- c("49-057-1003", "Harrisville", "Weber","184","104","31.7","31.4","25.4","24.1","25.4","5.19*")

#add year and pollutant cols
pm25_table_19$Year <- c(2019)
pm25_table_19$Pollutant <- c("PM2.5")


