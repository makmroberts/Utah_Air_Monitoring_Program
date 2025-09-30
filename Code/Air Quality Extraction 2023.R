library(tabulapdf)
library(here)
library(dplyr)
library(openxlsx)
library(tibble)
library(tidyr)

pdf_file23 <- here("Data/Air Quality ALL PARAMETERS 2023.pdf")

pdf_tables23 <- extract_tables(pdf_file23)

#CO 2023 data
CO_table_23 <- pdf_tables23[[1]]

#removing empty rows/columns
CO_table_23 <- CO_table_23[-c(1,2,4,6,7,9,12,14,15), -c(2,3,6,7,17)]

#rename cols
colnames(CO_table_23)[1] <- "Site ID"
colnames(CO_table_23)[2] <- "City"
colnames(CO_table_23)[3] <- "County"
colnames(CO_table_23)[4] <- "Meth"
colnames(CO_table_23)[5] <- "# Obs"
colnames(CO_table_23)[6] <- "1st Max 1-Hr"
colnames(CO_table_23)[7] <- "2nd Max 1-Hr"
colnames(CO_table_23)[8] <- "Obs >1Hr STD"
colnames(CO_table_23)[9] <- "1st Max 8-Hr"
colnames(CO_table_23)[10] <- "2nd Max 8-Hr"
colnames(CO_table_23)[11] <- "Obs >8Hr STD"
colnames(CO_table_23)[12] <- "Cert and Eval"

#add year and pollutant columns
CO_table_23$Year <- c(2023)
CO_table_23$Pollutant <- c("Carbon Monoxide")


#SO2 2023 data
SO2_table_23 <- pdf_tables23[[2]]

#removing empty rows/columns
SO2_table_23 <- SO2_table_23[-c(1,2,4,6,7,8,10), -c(2,3,6,7,16)]

#renaming columns
colnames(SO2_table_23)[1] <- "Site ID"
colnames(SO2_table_23)[2] <- "City"
colnames(SO2_table_23)[3] <- "County"
colnames(SO2_table_23)[4] <- "Meth"
colnames(SO2_table_23)[5] <- "Comp Qtrs"
colnames(SO2_table_23)[6] <- "1st Max 1-Hr"
colnames(SO2_table_23)[7] <- "2nd Max 1-Hr"
colnames(SO2_table_23)[8] <- "99th Pctl 1-Hr"
colnames(SO2_table_23)[9] <- "1st Max 24-Hr"
colnames(SO2_table_23)[10] <- "2nd Max 24-Hr"
colnames(SO2_table_23)[11] <- "Days >24Hr STD"

#separate Meth and Obs columns, Cert/Eval and EDT columns
SO2_table_23 <- separate(SO2_table_23, Meth, c("Meth", "Obs"), sep = " ")

#add year and pollutant columns
SO2_table_23$Year <- c(2023)
SO2_table_23$Pollutant <- c("Sulfur Dioxide")


#NO2 Data
NO2_table1_23 <- pdf_tables23[[3]]
NO2_table2_23 <- pdf_tables23[[4]]

NO2_table_23 <- merge(NO2_table1_23, NO2_table2_23, all = TRUE)

#remove empty columns and rows
NO2_table_23 <- NO2_table_23[-c(27:65), -c(2,3,6,7,15)]

#renaming columns
colnames(NO2_table_23)[1] <- "Site ID"
colnames(NO2_table_23)[2] <- "City"
colnames(NO2_table_23)[3] <- "County"
colnames(NO2_table_23)[4] <- "Meth"
colnames(NO2_table_23)[5] <- "Comp Qtrs"
colnames(NO2_table_23)[6] <- "1st Max 1-Hr"
colnames(NO2_table_23)[7] <- "2nd Max 1-Hr"
colnames(NO2_table_23)[8] <- "98th Pctl 1-Hr"
colnames(NO2_table_23)[9] <- "Obs"
colnames(NO2_table_23)[10] <- "Pct Comp"

#add missing 27th row
NO2_table_23[27,] <- c("49-057-1003", "Harrisville", "Weber", "099", "4", "51.3", "48.7", "44.1", "8593", "98")

#add year and pollutant columns 
NO2_table_23$Year <- c(2023)
NO2_table_23$Pollutant <- c("Nitrogen Dioxide")


#1-hr ozone data
ozone1_table1_23 <- pdf_tables23[[5]]
ozone1_table2_23 <- pdf_tables23[[6]]
ozone1_table3_23 <- pdf_tables23[[7]]

ozone1_table_23 <- merge(ozone1_table1_23, ozone1_table2_23, all = TRUE)
ozone1_table_23 <- merge(ozone1_table_23, ozone1_table3_23, all = TRUE)

#remove empty rows cols
ozone1_table_23 <- ozone1_table_23[-c(31:72), -c(2,3,6,7,18)]

#renaming columns
colnames(ozone1_table_23)[1] <- "Site ID"
colnames(ozone1_table_23)[2] <- "City"
colnames(ozone1_table_23)[3] <- "County"
colnames(ozone1_table_23)[4] <- "Meth"
colnames(ozone1_table_23)[5] <- "Valid Days Meas"
colnames(ozone1_table_23)[6] <- "Num Days Req"
colnames(ozone1_table_23)[7] <- "1st Max 1-Hr"
colnames(ozone1_table_23)[8] <- "2nd Max 1-Hr"
colnames(ozone1_table_23)[9] <- "3rd Max 1-Hr"
colnames(ozone1_table_23)[10] <- "4th Max 1-Hr"
colnames(ozone1_table_23)[11] <- "Day Max> STD"
colnames(ozone1_table_23)[12] <- "Est Days> STD"
colnames(ozone1_table_23)[13] <- "Miss Days< STD"

#add year and pollutant cols
ozone1_table_23$Year <- c(2023)
ozone1_table_23$Pollutant <- c("Ozone")


#8-hr ozone data
ozone8_table1_23 <- pdf_tables23[[8]]
ozone8_table2_23 <- pdf_tables23[[9]]

ozone8_table_23 <- merge(ozone8_table1_23, ozone8_table2_23, all = TRUE)

#remove empty rows cols
ozone8_table_23 <- ozone8_table_23[-c(28:64), -c(2,3,6,7,17)]

#renaming columns
colnames(ozone8_table_23)[1] <- "Site ID"
colnames(ozone8_table_23)[2] <- "City"
colnames(ozone8_table_23)[3] <- "County"
colnames(ozone8_table_23)[4] <- "Meth"
colnames(ozone8_table_23)[5] <- "%Obs"
colnames(ozone8_table_23)[6] <- "Valid Days Meas"
colnames(ozone8_table_23)[7] <- "Num Days Req"
colnames(ozone8_table_23)[8] <- "1st Max 8-Hr"
colnames(ozone8_table_23)[9] <- "2nd Max 8-Hr"
colnames(ozone8_table_23)[10] <- "3rd Max 8-Hr"
colnames(ozone8_table_23)[11] <- "4th Max 8-Hr"
colnames(ozone8_table_23)[12] <- "Day Max> STD"

#add missing 28-30th row
ozone8_table_23[28,] <- c("49-053-0007","Hurricane","Washington","087","94","342","365",".064",".064",".064",".063","0")
ozone8_table_23[29,] <- c("49-053-0130","Virgin","Washington","047","97","354","365",".067",".065",".064",".064","0")
ozone8_table_23[30,] <- c("49-057-1003","Harrisville","Weber","087","99","363","365",".075",".074",".074",".070","3")

#add year and pollutant columns
ozone8_table_23$Year <- c(2023)
ozone8_table_23$Pollutant <- c("Ozone")


#pm10 data
pm10_table_23 <- pdf_tables23[[11]]

#delete empty rows/cols
pm10_table_23 <- pm10_table_23[-c(1,2,4,5,6,8,10,12,14,15,16,18,19,20,22,24,26,28,30,31,33,34),-c(2,3,6,7,17,18)]

#renaming columns
colnames(pm10_table_23)[1] <- "Site ID"
colnames(pm10_table_23)[2] <- "City"
colnames(pm10_table_23)[3] <- "County"
colnames(pm10_table_23)[4] <- "Meth"
colnames(pm10_table_23)[5] <- "#Obs"
colnames(pm10_table_23)[6] <- "Num Req"
colnames(pm10_table_23)[7] <- "Valid Days"
colnames(pm10_table_23)[8] <- "%Obs"
colnames(pm10_table_23)[9] <- "1st Max"
colnames(pm10_table_23)[10] <- "2nd Max"
colnames(pm10_table_23)[11] <- "3rd Max"
colnames(pm10_table_23)[12] <- "FourthMax"

#separate last col
pm10_table_23 <- separate(pm10_table_23, FourthMax, c("4th Max", "Day Max> STD", "Est Days> STD"), sep = " ")

#add row 14 data
pm10_table_23[14,] <- list("49-057-1003","Harrisville","Weber","226","7555","365","312","85","70","69","58","49","0","0")

#add year and pollutant columns
pm10_table_23$Year <- c(2023)
pm10_table_23$Pollutant <- c("PM10")


#pm2.5 data
pm25_table1_23 <- pdf_tables23[[12]]
pm25_table2_23 <- pdf_tables23[[13]]
pm25_table3_23 <- pdf_tables23[[14]]

pm25_table_23 <- merge(pm25_table1_23, pm25_table2_23, all = TRUE)
pm25_table_23 <- merge(pm25_table_23, pm25_table3_23, all = TRUE)

#delete empty rows cols
pm25_table_23 <- pm25_table_23[-c(39:94), -c(2,3,6,7,16,17)]

#rename cols
colnames(pm25_table_23)[1] <- "Site ID"
colnames(pm25_table_23)[2] <- "City"
colnames(pm25_table_23)[3] <- "County"
colnames(pm25_table_23)[4] <- "Meth"
colnames(pm25_table_23)[5] <- "Num Cred Days"
colnames(pm25_table_23)[6] <- "1st Max"
colnames(pm25_table_23)[7] <- "2nd Max"
colnames(pm25_table_23)[8] <- "3rd Max"
colnames(pm25_table_23)[9] <- "4th Max"
colnames(pm25_table_23)[10] <- "98th Percentile Value"
colnames(pm25_table_23)[11] <- "WTD Arith Mean"

#insert missing rows 
pm25_table_23[39,] <- list("49-053-0007","Hurricane","Washington","184","358","14.9","12.7","12.1","11.8","9.4","4.34")
pm25_table_23[40,] <- list("49-057-1003","Harrisville","Weber","145","348","49.5","29.4","26.1","23.6","21.7","5.96")
pm25_table_23[41,] <- list("49-057-1003","Harrisville","Weber","184","357","51.7","47.6","37.7","30","19.6","5.85")

#add year and pollutant cols
pm25_table_23$Year <- c(2023)
pm25_table_23$Pollutant <- c("PM2.5")
