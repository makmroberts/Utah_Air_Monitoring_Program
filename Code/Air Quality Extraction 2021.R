library(tabulapdf)
library(here)
library(dplyr)
library(openxlsx)
library(tibble)
library(tidyr)

pdf_file21 <- here("Data/Air Quality ALL PARAMETERS 2021.pdf")

pdf_tables21 <- extract_tables(pdf_file21)

#co data
CO_table_21 <- pdf_tables21[[1]]

#removing empty rows/columns
CO_table_21 <- CO_table_21[-c(1,2,4,6,7,9,12,14,15), -c(2,3,6,7,17)]

#rename cols
colnames(CO_table_21)[1] <- "Site ID"
colnames(CO_table_21)[2] <- "City"
colnames(CO_table_21)[3] <- "County"
colnames(CO_table_21)[4] <- "Meth"
colnames(CO_table_21)[5] <- "# Obs"
colnames(CO_table_21)[6] <- "1st Max 1-Hr"
colnames(CO_table_21)[7] <- "2nd Max 1-Hr"
colnames(CO_table_21)[8] <- "Obs >1Hr STD"
colnames(CO_table_21)[9] <- "1st Max 8-Hr"
colnames(CO_table_21)[10] <- "2nd Max 8-Hr"
colnames(CO_table_21)[11] <- "Obs >8Hr STD"
colnames(CO_table_21)[12] <- "Cert and Eval"

#add year and pollutant columns
CO_table_21$Year <- c(2021)
CO_table_21$Pollutant <- c("Carbon Monoxide")


#SO2 data
SO2_table_21 <- pdf_tables21[[2]]

#remove empty rows/cols
SO2_table_21 <- SO2_table_21[-c(1,2,4,6,7,8,10), -c(2,3,6,7,16)]

#rename cols
colnames(SO2_table_21)[1] <- "Site ID"
colnames(SO2_table_21)[2] <- "City"
colnames(SO2_table_21)[3] <- "County"
colnames(SO2_table_21)[4] <- "Meth"
colnames(SO2_table_21)[5] <- "Comp Qtrs"
colnames(SO2_table_21)[6] <- "1st Max 1-Hr"
colnames(SO2_table_21)[7] <- "2nd Max 1-Hr"
colnames(SO2_table_21)[8] <- "99th Pctl 1-Hr"
colnames(SO2_table_21)[9] <- "1st Max 24-Hr"
colnames(SO2_table_21)[10] <- "2nd Max 24-Hr"
colnames(SO2_table_21)[11] <- "Days >24Hr STD"

#separate meth/obs cols
SO2_table_21 <- separate(SO2_table_21, Meth, c("Meth", "Obs"), sep = " ")

#add year and pollutant columns
SO2_table_21$Year <- c(2021)
SO2_table_21$Pollutant <- c("Sulfur Dioxide")


#no2 data 
NO2_table1_21 <- pdf_tables21[[3]]
NO2_table2_21 <- pdf_tables21[[4]]

NO2_table_21 <- merge(NO2_table1_21, NO2_table2_21, all = TRUE)

#remove empty rows/cols
NO2_table_21 <- NO2_table_21[-c(26:62), -c(2,3,6,7,15)]

#rename cols
colnames(NO2_table_21)[1] <- "Site ID"
colnames(NO2_table_21)[2] <- "City"
colnames(NO2_table_21)[3] <- "County"
colnames(NO2_table_21)[4] <- "Meth"
colnames(NO2_table_21)[5] <- "Comp Qtrs"
colnames(NO2_table_21)[6] <- "1st Max 1-Hr"
colnames(NO2_table_21)[7] <- "2nd Max 1-Hr"
colnames(NO2_table_21)[8] <- "98th Pctl 1-Hr"
colnames(NO2_table_21)[9] <- "Obs"
colnames(NO2_table_21)[10] <- "Pct Comp"

#add year and pollutant cols
NO2_table_21$Year <- c(2021)
NO2_table_21$Pollutant <- c("Nitrogen Dioxide")



#ozone 1hr data
ozone1_table1_21 <- pdf_tables21[[5]]
ozone1_table2_21 <- pdf_tables21[[6]]
ozone1_table3_21 <- pdf_tables21[[7]]

ozone1_table_21 <- merge(ozone1_table1_21, ozone1_table2_21, all = TRUE)
ozone1_table_21 <- merge(ozone1_table_21, ozone1_table3_21, all = TRUE)

#remove empty rows/cols
ozone1_table_21 <- ozone1_table_21[-c(29:69), -c(2,3,6,7,18)]

#rename cols
colnames(ozone1_table_21)[1] <- "Site ID"
colnames(ozone1_table_21)[2] <- "City"
colnames(ozone1_table_21)[3] <- "County"
colnames(ozone1_table_21)[4] <- "Meth"
colnames(ozone1_table_21)[5] <- "Valid Days Meas"
colnames(ozone1_table_21)[6] <- "Num Days Req"
colnames(ozone1_table_21)[7] <- "1st Max 1-Hr"
colnames(ozone1_table_21)[8] <- "2nd Max 1-Hr"
colnames(ozone1_table_21)[9] <- "3rd Max 1-Hr"
colnames(ozone1_table_21)[10] <- "4th Max 1-Hr"
colnames(ozone1_table_21)[11] <- "Day Max> STD"
colnames(ozone1_table_21)[12] <- "Est Days> STD"
colnames(ozone1_table_21)[13] <- "Miss Days< STD"

#add year and pollutant cols
ozone1_table_21$Year <- c(2021)
ozone1_table_21$Pollutant <- c("Ozone")


#ozone 8hr data
ozone8_table1_21 <- pdf_tables21[[8]]
ozone8_table2_21 <- pdf_tables21[[9]]

ozone8_table_21 <- merge(ozone8_table1_21, ozone8_table2_21, all = TRUE)

#remove empty rows cols
ozone8_table_21 <- ozone8_table_21[-c(27:63), -c(2,3,6,7,17)]

#renaming columns
colnames(ozone8_table_21)[1] <- "Site ID"
colnames(ozone8_table_21)[2] <- "City"
colnames(ozone8_table_21)[3] <- "County"
colnames(ozone8_table_21)[4] <- "Meth"
colnames(ozone8_table_21)[5] <- "%Obs"
colnames(ozone8_table_21)[6] <- "Valid Days Meas"
colnames(ozone8_table_21)[7] <- "Num Days Req"
colnames(ozone8_table_21)[8] <- "1st Max 8-Hr"
colnames(ozone8_table_21)[9] <- "2nd Max 8-Hr"
colnames(ozone8_table_21)[10] <- "3rd Max 8-Hr"
colnames(ozone8_table_21)[11] <- "4th Max 8-Hr"
colnames(ozone8_table_21)[12] <- "Day Max> STD"

#add missing rows
ozone8_table_21[27,] <- c("49-053-0130","Virgin","Washington","47","98","356","365","0.090","0.073","0.069","0.067","2")
ozone8_table_21[28,] <- c("49-057-1003","Harrisville","Weber","87","96","350","365","0.082","0.077","0.077","0.077","10")

#add year and pollutant cols
ozone8_table_21$Year <- c(2021)
ozone8_table_21$Pollutant <- c("Ozone")


#pm10
pm10_table_21 <- pdf_tables21[[10]]

#remove empty rows/cols
pm10_table_21 <- pm10_table_21[-c(1,2,4,6,8,9,10,12,14,16,17,18,20,22,24,25),-c(2,3,6,7,17,18)]

#renaming columns
colnames(pm10_table_21)[1] <- "Site ID"
colnames(pm10_table_21)[2] <- "City"
colnames(pm10_table_21)[3] <- "County"
colnames(pm10_table_21)[4] <- "Meth"
colnames(pm10_table_21)[5] <- "#Obs"
colnames(pm10_table_21)[6] <- "Num Req"
colnames(pm10_table_21)[7] <- "Valid Days"
colnames(pm10_table_21)[8] <- "%Obs"
colnames(pm10_table_21)[9] <- "1st Max"
colnames(pm10_table_21)[10] <- "2nd Max"
colnames(pm10_table_21)[11] <- "3rd Max"
colnames(pm10_table_21)[12] <- "FourthMax"

#separate last col
pm10_table_21 <- separate(pm10_table_21, FourthMax, c("4th Max", "Day Max> STD", "Est Days> STD"), sep = " ")

#add year and pollutant columns
pm10_table_21$Year <- c(2021)
pm10_table_21$Pollutant <- c("PM10")




#pm2.5 data
pm25_table1_21 <- pdf_tables21[[11]]
pm25_table2_21 <- pdf_tables21[[12]]
pm25_table3_21 <- pdf_tables21[[13]]

pm25_table_21 <- merge(pm25_table1_21, pm25_table2_21, all = TRUE)
pm25_table_21 <- merge(pm25_table_21, pm25_table3_21, all = TRUE)

#delete empty rows cols
pm25_table_21 <- pm25_table_21[-c(38:91), -c(2,3,6,7,16,17)]

#rename cols
colnames(pm25_table_21)[1] <- "Site ID"
colnames(pm25_table_21)[2] <- "City"
colnames(pm25_table_21)[3] <- "County"
colnames(pm25_table_21)[4] <- "Meth"
colnames(pm25_table_21)[5] <- "Num Cred Days"
colnames(pm25_table_21)[6] <- "1st Max"
colnames(pm25_table_21)[7] <- "2nd Max"
colnames(pm25_table_21)[8] <- "3rd Max"
colnames(pm25_table_21)[9] <- "4th Max"
colnames(pm25_table_21)[10] <- "98th Percentile Value"
colnames(pm25_table_21)[11] <- "WTD Arith Mean"

#add year and pollutant cols
pm25_table_21$Year <- c(2021)
pm25_table_21$Pollutant <- c("PM2.5")







