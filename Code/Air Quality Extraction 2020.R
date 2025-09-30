library(tabulapdf)
library(here)
library(dplyr)
library(openxlsx)
library(tibble)
library(tidyr)

pdf_file20 <- here("Data/Air Quality ALL PARAMETERS 2020.pdf")

pdf_tables20 <- extract_tables(pdf_file20)

#co data
CO_table_20 <- pdf_tables20[[1]]

#removing empty rows/columns
CO_table_20 <- CO_table_20[-c(1,2,4,6,7,9,12,14,15), -c(2,3,6,7,17)]

#rename cols
colnames(CO_table_20)[1] <- "Site ID"
colnames(CO_table_20)[2] <- "City"
colnames(CO_table_20)[3] <- "County"
colnames(CO_table_20)[4] <- "Meth"
colnames(CO_table_20)[5] <- "# Obs"
colnames(CO_table_20)[6] <- "1st Max 1-Hr"
colnames(CO_table_20)[7] <- "2nd Max 1-Hr"
colnames(CO_table_20)[8] <- "Obs >1Hr STD"
colnames(CO_table_20)[9] <- "1st Max 8-Hr"
colnames(CO_table_20)[10] <- "2nd Max 8-Hr"
colnames(CO_table_20)[11] <- "Obs >8Hr STD"
colnames(CO_table_20)[12] <- "Cert and Eval"

#add year and pollutant columns
CO_table_20$Year <- c(2020)
CO_table_20$Pollutant <- c("Carbon Monoxide")


#SO2 data
SO2_table_20 <- pdf_tables20[[2]]

#remove empty rows/cols
SO2_table_20 <- SO2_table_20[-c(1,2,4,6,7,8,10), -c(2,3,6,7,16)]

#rename cols
colnames(SO2_table_20)[1] <- "Site ID"
colnames(SO2_table_20)[2] <- "City"
colnames(SO2_table_20)[3] <- "County"
colnames(SO2_table_20)[4] <- "Meth"
colnames(SO2_table_20)[5] <- "Comp Qtrs"
colnames(SO2_table_20)[6] <- "1st Max 1-Hr"
colnames(SO2_table_20)[7] <- "2nd Max 1-Hr"
colnames(SO2_table_20)[8] <- "99th Pctl 1-Hr"
colnames(SO2_table_20)[9] <- "1st Max 24-Hr"
colnames(SO2_table_20)[10] <- "2nd Max 24-Hr"
colnames(SO2_table_20)[11] <- "Days >24Hr STD"

#separate meth/obs cols
SO2_table_20 <- separate(SO2_table_20, Meth, c("Meth", "Obs"), sep = " ")

#add year and pollutant columns
SO2_table_20$Year <- c(2020)
SO2_table_20$Pollutant <- c("Sulfur Dioxide")


#no2 data 
NO2_table1_20 <- pdf_tables20[[3]]
NO2_table2_20 <- pdf_tables20[[4]]

NO2_table_20 <- merge(NO2_table1_20, NO2_table2_20, all = TRUE)

#remove empty rows/cols
NO2_table_20 <- NO2_table_20[-c(25:60), -c(2,3,6,7,15)]

#rename cols
colnames(NO2_table_20)[1] <- "Site ID"
colnames(NO2_table_20)[2] <- "City"
colnames(NO2_table_20)[3] <- "County"
colnames(NO2_table_20)[4] <- "Meth"
colnames(NO2_table_20)[5] <- "Comp Qtrs"
colnames(NO2_table_20)[6] <- "1st Max 1-Hr"
colnames(NO2_table_20)[7] <- "2nd Max 1-Hr"
colnames(NO2_table_20)[8] <- "98th Pctl 1-Hr"
colnames(NO2_table_20)[9] <- "Obs"
colnames(NO2_table_20)[10] <- "Pct Comp"

#add year and pollutant cols
NO2_table_20$Year <- c(2020)
NO2_table_20$Pollutant <- c("Nitrogen Dioxide")



#ozone 1hr data
ozone1_table1_20 <- pdf_tables20[[5]]
ozone1_table2_20 <- pdf_tables20[[6]]
ozone1_table3_20 <- pdf_tables20[[7]]

ozone1_table_20 <- merge(ozone1_table1_20, ozone1_table2_20, all = TRUE)
ozone1_table_20 <- merge(ozone1_table_20, ozone1_table3_20, all = TRUE)

#remove empty rows/cols
ozone1_table_20 <- ozone1_table_20[-c(28:65), -c(2,3,6,7,18)]

#rename cols
colnames(ozone1_table_20)[1] <- "Site ID"
colnames(ozone1_table_20)[2] <- "City"
colnames(ozone1_table_20)[3] <- "County"
colnames(ozone1_table_20)[4] <- "Meth"
colnames(ozone1_table_20)[5] <- "Valid Days Meas"
colnames(ozone1_table_20)[6] <- "Num Days Req"
colnames(ozone1_table_20)[7] <- "1st Max 1-Hr"
colnames(ozone1_table_20)[8] <- "2nd Max 1-Hr"
colnames(ozone1_table_20)[9] <- "3rd Max 1-Hr"
colnames(ozone1_table_20)[10] <- "4th Max 1-Hr"
colnames(ozone1_table_20)[11] <- "Day Max> STD"
colnames(ozone1_table_20)[12] <- "Est Days> STD"
colnames(ozone1_table_20)[13] <- "Miss Days< STD"

#add year and pollutant cols
ozone1_table_20$Year <- c(2020)
ozone1_table_20$Pollutant <- c("Ozone")


#ozone 8hr data
ozone8_table1_20 <- pdf_tables20[[8]]
ozone8_table2_20 <- pdf_tables20[[9]]

ozone8_table_20 <- merge(ozone8_table1_20, ozone8_table2_20, all = TRUE)

#remove empty rows cols
ozone8_table_20 <- ozone8_table_20[-c(26:61), -c(2,3,6,7,17)]

#renaming columns
colnames(ozone8_table_20)[1] <- "Site ID"
colnames(ozone8_table_20)[2] <- "City"
colnames(ozone8_table_20)[3] <- "County"
colnames(ozone8_table_20)[4] <- "Meth"
colnames(ozone8_table_20)[5] <- "%Obs"
colnames(ozone8_table_20)[6] <- "Valid Days Meas"
colnames(ozone8_table_20)[7] <- "Num Days Req"
colnames(ozone8_table_20)[8] <- "1st Max 8-Hr"
colnames(ozone8_table_20)[9] <- "2nd Max 8-Hr"
colnames(ozone8_table_20)[10] <- "3rd Max 8-Hr"
colnames(ozone8_table_20)[11] <- "4th Max 8-Hr"
colnames(ozone8_table_20)[12] <- "Day Max> STD"

#add missing rows
ozone8_table_20[26,] <- c("49-053-0130","Virgin","Washington","47","99","362","366","0.074","0.072","0.072","0.067","0")
ozone8_table_20[27,] <- c("49-057-1003","Harrisville","Weber","87","98","358","366","0.082","0.078","0.076","0.074","3")

#add year and pollutant cols
ozone8_table_20$Year <- c(2020)
ozone8_table_20$Pollutant <- c("Ozone")


#pm10
pm10_table_20 <- pdf_tables20[[10]]

#remove empty rows/cols
pm10_table_20 <- pm10_table_20[-c(1,2,4,6,8,9,10,12,13,14,16,18,20,21),-c(2,3,6,7,17,18)]

#renaming columns
colnames(pm10_table_20)[1] <- "Site ID"
colnames(pm10_table_20)[2] <- "City"
colnames(pm10_table_20)[3] <- "County"
colnames(pm10_table_20)[4] <- "Meth"
colnames(pm10_table_20)[5] <- "#Obs"
colnames(pm10_table_20)[6] <- "Num Req"
colnames(pm10_table_20)[7] <- "Valid Days"
colnames(pm10_table_20)[8] <- "%Obs"
colnames(pm10_table_20)[9] <- "1st Max"
colnames(pm10_table_20)[10] <- "2nd Max"
colnames(pm10_table_20)[11] <- "3rd Max"
colnames(pm10_table_20)[12] <- "FourthMax"

#separate last col
pm10_table_20 <- separate(pm10_table_20, FourthMax, c("4th Max", "Day Max> STD", "Est Days> STD"), sep = " ")

#add year and pollutant columns
pm10_table_20$Year <- c(2020)
pm10_table_20$Pollutant <- c("PM10")




#pm2.5 data
pm25_table1_20 <- pdf_tables20[[11]]
pm25_table2_20 <- pdf_tables20[[12]]
pm25_table3_20 <- pdf_tables20[[13]]

pm25_table_20 <- merge(pm25_table1_20, pm25_table2_20, all = TRUE)
pm25_table_20 <- merge(pm25_table_20, pm25_table3_20, all = TRUE)

#delete empty rows cols
pm25_table_20 <- pm25_table_20[-c(34:79), -c(2,3,6,7,16,17)]

#rename cols
colnames(pm25_table_20)[1] <- "Site ID"
colnames(pm25_table_20)[2] <- "City"
colnames(pm25_table_20)[3] <- "County"
colnames(pm25_table_20)[4] <- "Meth"
colnames(pm25_table_20)[5] <- "Num Cred Days"
colnames(pm25_table_20)[6] <- "1st Max"
colnames(pm25_table_20)[7] <- "2nd Max"
colnames(pm25_table_20)[8] <- "3rd Max"
colnames(pm25_table_20)[9] <- "4th Max"
colnames(pm25_table_20)[10] <- "98th Percentile Value"
colnames(pm25_table_20)[11] <- "WTD Arith Mean"

#add year and pollutant cols
pm25_table_20$Year <- c(2020)
pm25_table_20$Pollutant <- c("PM2.5")







