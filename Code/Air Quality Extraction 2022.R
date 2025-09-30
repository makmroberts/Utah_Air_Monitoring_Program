library(tabulapdf)
library(here)
library(dplyr)
library(openxlsx)
library(tibble)
library(tidyr)

pdf_file22 <- here("Data/Air Quality ALL PARAMETERS 2022.pdf")

pdf_tables22 <- extract_tables(pdf_file22)

#co data
CO_table_22 <- pdf_tables22[[1]]

#remove empty rows/cols
CO_table_22 <- CO_table_22[-c(1,2,4,6,7,9,12,14,15), -c(2,3,6,7,17)]

#rename cols
colnames(CO_table_22)[1] <- "Site ID"
colnames(CO_table_22)[2] <- "City"
colnames(CO_table_22)[3] <- "County"
colnames(CO_table_22)[4] <- "Meth"
colnames(CO_table_22)[5] <- "# Obs"
colnames(CO_table_22)[6] <- "1st Max 1-Hr"
colnames(CO_table_22)[7] <- "2nd Max 1-Hr"
colnames(CO_table_22)[8] <- "Obs >1Hr STD"
colnames(CO_table_22)[9] <- "1st Max 8-Hr"
colnames(CO_table_22)[10] <- "2nd Max 8-Hr"
colnames(CO_table_22)[11] <- "Obs >8Hr STD"
colnames(CO_table_22)[12] <- "Cert and Eval"

#insert year and pollutant cols
CO_table_22$Year <- c(2022)
CO_table_22$Pollutant <- c("Carbon Monoxide")


#SO2 data
SO2_table_22 <- pdf_tables22[[2]]

#remove empty rows/cols
SO2_table_22 <- SO2_table_22[-c(1,2,4,6,7,8,10), -c(2,3,6,7,16)]

#rename cols
colnames(SO2_table_22)[1] <- "Site ID"
colnames(SO2_table_22)[2] <- "City"
colnames(SO2_table_22)[3] <- "County"
colnames(SO2_table_22)[4] <- "Meth"
colnames(SO2_table_22)[5] <- "Comp Qtrs"
colnames(SO2_table_22)[6] <- "1st Max 1-Hr"
colnames(SO2_table_22)[7] <- "2nd Max 1-Hr"
colnames(SO2_table_22)[8] <- "99th Pctl 1-Hr"
colnames(SO2_table_22)[9] <- "1st Max 24-Hr"
colnames(SO2_table_22)[10] <- "2nd Max 24-Hr"
colnames(SO2_table_22)[11] <- "Days >24Hr STD"

#separate meth/obs cols
SO2_table_22 <- separate(SO2_table_22, Meth, c("Meth", "Obs"), sep = " ")

#add year and pollutant columns
SO2_table_22$Year <- c(2022)
SO2_table_22$Pollutant <- c("Sulfur Dioxide")


#no2 data 
NO2_table1_22 <- pdf_tables22[[3]]
NO2_table2_22 <- pdf_tables22[[4]]

NO2_table_22 <- merge(NO2_table1_22, NO2_table2_22, all = TRUE)

#remove empty rows/cols
NO2_table_22 <- NO2_table_22[-c(27:66), -c(2,3,6,7,15)]

#rename cols
colnames(NO2_table_22)[1] <- "Site ID"
colnames(NO2_table_22)[2] <- "City"
colnames(NO2_table_22)[3] <- "County"
colnames(NO2_table_22)[4] <- "Meth"
colnames(NO2_table_22)[5] <- "Comp Qtrs"
colnames(NO2_table_22)[6] <- "1st Max 1-Hr"
colnames(NO2_table_22)[7] <- "2nd Max 1-Hr"
colnames(NO2_table_22)[8] <- "98th Pctl 1-Hr"
colnames(NO2_table_22)[9] <- "Obs"
colnames(NO2_table_22)[10] <- "Pct Comp"

#add year and pollutant cols
NO2_table_22$Year <- c(2022)
NO2_table_22$Pollutant <- c("Nitrogen Dioxide")


#ozone 1hr data
ozone1_table1_22 <- pdf_tables22[[5]]
ozone1_table2_22 <- pdf_tables22[[6]]
ozone1_table3_22 <- pdf_tables22[[7]]

ozone1_table_22 <- merge(ozone1_table1_22, ozone1_table2_22, all = TRUE)
ozone1_table_22 <- merge(ozone1_table_22, ozone1_table3_22, all = TRUE)

#remove empty rows/cols
ozone1_table_22 <- ozone1_table_22[-c(31:72), -c(2,3,6,7,18)]

#rename cols
colnames(ozone1_table_22)[1] <- "Site ID"
colnames(ozone1_table_22)[2] <- "City"
colnames(ozone1_table_22)[3] <- "County"
colnames(ozone1_table_22)[4] <- "Meth"
colnames(ozone1_table_22)[5] <- "Valid Days Meas"
colnames(ozone1_table_22)[6] <- "Num Days Req"
colnames(ozone1_table_22)[7] <- "1st Max 1-Hr"
colnames(ozone1_table_22)[8] <- "2nd Max 1-Hr"
colnames(ozone1_table_22)[9] <- "3rd Max 1-Hr"
colnames(ozone1_table_22)[10] <- "4th Max 1-Hr"
colnames(ozone1_table_22)[11] <- "Day Max> STD"
colnames(ozone1_table_22)[12] <- "Est Days> STD"
colnames(ozone1_table_22)[13] <- "Miss Days< STD"

#add year and pollutant cols
ozone1_table_22$Year <- c(2022)
ozone1_table_22$Pollutant <- c("Ozone")


#ozone 8hr data
ozone8_table1_22 <- pdf_tables22[[8]]
ozone8_table2_22 <- pdf_tables22[[9]]

ozone8_table_22 <- merge(ozone8_table1_22, ozone8_table2_22, all = TRUE)

#remove empty rows cols
ozone8_table_22 <- ozone8_table_22[-c(28:64), -c(2,3,6,7,17)]

#renaming columns
colnames(ozone8_table_22)[1] <- "Site ID"
colnames(ozone8_table_22)[2] <- "City"
colnames(ozone8_table_22)[3] <- "County"
colnames(ozone8_table_22)[4] <- "Meth"
colnames(ozone8_table_22)[5] <- "%Obs"
colnames(ozone8_table_22)[6] <- "Valid Days Meas"
colnames(ozone8_table_22)[7] <- "Num Days Req"
colnames(ozone8_table_22)[8] <- "1st Max 8-Hr"
colnames(ozone8_table_22)[9] <- "2nd Max 8-Hr"
colnames(ozone8_table_22)[10] <- "3rd Max 8-Hr"
colnames(ozone8_table_22)[11] <- "4th Max 8-Hr"
colnames(ozone8_table_22)[12] <- "Day Max> STD"

#add missing rows
ozone8_table_22[28,] <- c("49-053-0007","Hurricane","Washington","87","99","363","365","0.067","0.066","0.064","0.064","0")
ozone8_table_22[29,] <- c("49-053-0130","Virgin","Washington","47","98","358","365","0.069","0.065","0.064","0.064","0")
ozone8_table_22[30,] <- c("49-057-1003","Harrisville","Weber","87","98","356","365","0.074","0.073","0.072","0.071","4")

#add year and pollutant cols
ozone8_table_22$Year <- c(2022)
ozone8_table_22$Pollutant <- c("Ozone")


#pm10
pm10_table_22 <- pdf_tables22[[11]]

#remove empty rows/cols
pm10_table_22 <- pm10_table_22[-c(1,2,4,5,6,8,10,12,14,15,16,18,19,20,22,24,26,28,30,31,33,34),-c(2,3,6,7,17,18)]

#renaming columns
colnames(pm10_table_22)[1] <- "Site ID"
colnames(pm10_table_22)[2] <- "City"
colnames(pm10_table_22)[3] <- "County"
colnames(pm10_table_22)[4] <- "Meth"
colnames(pm10_table_22)[5] <- "#Obs"
colnames(pm10_table_22)[6] <- "Num Req"
colnames(pm10_table_22)[7] <- "Valid Days"
colnames(pm10_table_22)[8] <- "%Obs"
colnames(pm10_table_22)[9] <- "1st Max"
colnames(pm10_table_22)[10] <- "2nd Max"
colnames(pm10_table_22)[11] <- "3rd Max"
colnames(pm10_table_22)[12] <- "FourthMax"

#separate last col
pm10_table_22 <- separate(pm10_table_22, FourthMax, c("4th Max", "Day Max> STD", "Est Days> STD"), sep = " ")

#add missing row
pm10_table_22[14,] <- list("49-057-1003","Harrisville","Weber","226","8485","365","353","97","126","126","76","73","0","0")

#add year and pollutant columns
pm10_table_22$Year <- c(2022)
pm10_table_22$Pollutant <- c("PM10")


#pm2.5 data
pm25_table1_22 <- pdf_tables22[[12]]
pm25_table2_22 <- pdf_tables22[[13]]
pm25_table3_22 <- pdf_tables22[[14]]

pm25_table_22 <- merge(pm25_table1_22, pm25_table2_22, all = TRUE)
pm25_table_22 <- merge(pm25_table_22, pm25_table3_22, all = TRUE)

#delete empty rows cols
pm25_table_22 <- pm25_table_22[-c(39:98), -c(2,3,6,7,16,17)]

#rename cols
colnames(pm25_table_22)[1] <- "Site ID"
colnames(pm25_table_22)[2] <- "City"
colnames(pm25_table_22)[3] <- "County"
colnames(pm25_table_22)[4] <- "Meth"
colnames(pm25_table_22)[5] <- "Num Cred Days"
colnames(pm25_table_22)[6] <- "1st Max"
colnames(pm25_table_22)[7] <- "2nd Max"
colnames(pm25_table_22)[8] <- "3rd Max"
colnames(pm25_table_22)[9] <- "4th Max"
colnames(pm25_table_22)[10] <- "98th Percentile Value"
colnames(pm25_table_22)[11] <- "WTD Arith Mean"

#add missing row
pm25_table_22[39,] <- list("49-057-1003","Harrisville","Weber","184","345","43.6","38.2","32.2","31.0","26.6","6.73")

#add year and pollutant cols
pm25_table_22$Year <- c(2022)
pm25_table_22$Pollutant <- c("PM2.5")


