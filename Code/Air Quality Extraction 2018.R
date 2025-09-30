library(tabulapdf)
library(here)
library(dplyr)
library(openxlsx)
library(tibble)
library(tidyr)

pdf_file18 <- here("Data/Air Quality ALL PARAMETERS 2018.pdf")

pdf_tables18 <- extract_tables(pdf_file18)

#co data
CO_table_18 <- pdf_tables18[[1]]

#removing empty rows/columns
CO_table_18 <- CO_table_18[-c(1,2,4,6,7,9,11,12), -c(2,3,6,7,17)]

#rename cols
colnames(CO_table_18)[1] <- "Site ID"
colnames(CO_table_18)[2] <- "City"
colnames(CO_table_18)[3] <- "County"
colnames(CO_table_18)[4] <- "Meth"
colnames(CO_table_18)[5] <- "# Obs"
colnames(CO_table_18)[6] <- "1st Max 1-Hr"
colnames(CO_table_18)[7] <- "2nd Max 1-Hr"
colnames(CO_table_18)[8] <- "Obs >1Hr STD"
colnames(CO_table_18)[9] <- "1st Max 8-Hr"
colnames(CO_table_18)[10] <- "2nd Max 8-Hr"
colnames(CO_table_18)[11] <- "Obs >8Hr STD"
colnames(CO_table_18)[12] <- "Cert and Eval"

#add year and pollutant columns
CO_table_18$Year <- c(2018)
CO_table_18$Pollutant <- c("Carbon Monoxide")


#SO2 data - not read in from pdf. Use 19 framework and manually enter
SO2_table_18 <- SO2_table_19[-c(1:6),]
SO2_table_18[1,] <- list("49-035-2005","Midvale","Salt Lake","100","5593","2","5.0","4.0","3.0","1.3","1.2","0",2018,"Sulfur Dioxide")
SO2_table_18[2,] <- list("49-035-3006","Salt Lake","Salt Lake","560","7142","3","4.6","4.1","3.7","2.3","2.3","0",2018,"Sulfur Dioxide")
SO2_table_18[3,] <- list("49-035-3010","Salt Lake","Salt Lake","100","6309","2","7.0","5.0","5.0","1.7","1.4","0",2018,"Sulfur Dioxide")

#no2 data 
NO2_table1_18 <- pdf_tables18[[2]]
NO2_table2_18 <- pdf_tables18[[3]]

no2_table_18 <- merge(NO2_table1_18, NO2_table2_18, all = TRUE)

#remove empty rows/cols
no2_table_18 <- no2_table_18[-c(23:59), -c(2,3,6,7,15)]

#rename cols
colnames(no2_table_18)[1] <- "Site ID"
colnames(no2_table_18)[2] <- "City"
colnames(no2_table_18)[3] <- "County"
colnames(no2_table_18)[4] <- "Meth"
colnames(no2_table_18)[5] <- "Comp Qtrs"
colnames(no2_table_18)[6] <- "1st Max 1-Hr"
colnames(no2_table_18)[7] <- "2nd Max 1-Hr"
colnames(no2_table_18)[8] <- "98th Pctl 1-Hr"
colnames(no2_table_18)[9] <- "Obs"
colnames(no2_table_18)[10] <- "Pct Comp"

#add year and pollutant cols
no2_table_18$Year <- c(2018)
no2_table_18$Pollutant <- c("Nitrogen Dioxide")



#ozone 1hr data
ozone1_table1_18 <- pdf_tables18[[4]]
ozone1_table2_18 <- pdf_tables18[[5]]

ozone1_table_18 <- merge(ozone1_table1_18, ozone1_table2_18, all = TRUE)

#remove empty rows/cols
ozone1_table_18 <- ozone1_table_18[-c(26:64), -c(2,3,6,7,18)]

#rename cols
colnames(ozone1_table_18)[1] <- "Site ID"
colnames(ozone1_table_18)[2] <- "City"
colnames(ozone1_table_18)[3] <- "County"
colnames(ozone1_table_18)[4] <- "Meth"
colnames(ozone1_table_18)[5] <- "Valid Days Meas"
colnames(ozone1_table_18)[6] <- "Num Days Req"
colnames(ozone1_table_18)[7] <- "1st Max 1-Hr"
colnames(ozone1_table_18)[8] <- "2nd Max 1-Hr"
colnames(ozone1_table_18)[9] <- "3rd Max 1-Hr"
colnames(ozone1_table_18)[10] <- "4th Max 1-Hr"
colnames(ozone1_table_18)[11] <- "Day Max> STD"
colnames(ozone1_table_18)[12] <- "Est Days> STD"
colnames(ozone1_table_18)[13] <- "Miss Days< STD"

#add missing row
ozone1_table_18[26,] <- c("49-057-1003","Harrisville","Weber","087", "364", "365", ".102", ".093",".090",".088","0","0.0","1")
 
#add year and pollutant cols
ozone1_table_18$Year <- c(2018)
ozone1_table_18$Pollutant <- c("Ozone")


#ozone 8hr data
ozone8_table1_18 <- pdf_tables18[[6]]
ozone8_table2_18 <- pdf_tables18[[7]]

ozone8_table_18 <- merge(ozone8_table1_18, ozone8_table2_18, all = TRUE)

#remove empty rows cols
ozone8_table_18 <- ozone8_table_18[-c(26:64), -c(2,3,6,7,17)]

#renaming columns
colnames(ozone8_table_18)[1] <- "Site ID"
colnames(ozone8_table_18)[2] <- "City"
colnames(ozone8_table_18)[3] <- "County"
colnames(ozone8_table_18)[4] <- "Meth"
colnames(ozone8_table_18)[5] <- "%Obs"
colnames(ozone8_table_18)[6] <- "Valid Days Meas"
colnames(ozone8_table_18)[7] <- "Num Days Req"
colnames(ozone8_table_18)[8] <- "1st Max 8-Hr"
colnames(ozone8_table_18)[9] <- "2nd Max 8-Hr"
colnames(ozone8_table_18)[10] <- "3rd Max 8-Hr"
colnames(ozone8_table_18)[11] <- "4th Max 8-Hr"
colnames(ozone8_table_18)[12] <- "Day Max> STD"

#add missing row
ozone8_table_18[26,] <- c("49-057-1003", "Harrisville", "Weber", "087","99","363","365",".086",".078",".078", ".077","4")

#add year and pollutant cols
ozone8_table_18$Year <- c(2018)
ozone8_table_18$Pollutant <- c("Ozone")


#pm10
pm10_table_18 <- pdf_tables18[[8]]

#remove empty rows/cols
pm10_table_18 <- pm10_table_18[-c(1,2,4,6,8,9,10,12,13,14,16,18,19),-c(2,3,6,7,17,18)]

#renaming columns
colnames(pm10_table_18)[1] <- "Site ID"
colnames(pm10_table_18)[2] <- "City"
colnames(pm10_table_18)[3] <- "County"
colnames(pm10_table_18)[4] <- "Meth"
colnames(pm10_table_18)[5] <- "#Obs"
colnames(pm10_table_18)[6] <- "Num Req"
colnames(pm10_table_18)[7] <- "Valid Days"
colnames(pm10_table_18)[8] <- "%Obs"
colnames(pm10_table_18)[9] <- "1st Max"
colnames(pm10_table_18)[10] <- "2nd Max"
colnames(pm10_table_18)[11] <- "3rd Max"
colnames(pm10_table_18)[12] <- "FourthMax"

#separate last col
pm10_table_18 <- separate(pm10_table_18, FourthMax, c("4th Max", "Day Max> STD", "Est Days> STD"), sep = " ")

#add year and pollutant columns
pm10_table_18$Year <- c(2018)
pm10_table_18$Pollutant <- c("PM10")




#pm2.5 data
pm25_table1_18 <- pdf_tables18[[9]]
pm25_table2_18 <- pdf_tables18[[10]]
pm25_table3_18 <- pdf_tables18[[11]]

pm25_table_18 <- merge(pm25_table1_18, pm25_table2_18, all = TRUE)
pm25_table_18 <- merge(pm25_table_18, pm25_table3_18, all = TRUE)

#delete empty rows cols
pm25_table_18 <- pm25_table_18[-c(31:83), -c(2,3,6,7,16,17)]

#rename cols
colnames(pm25_table_18)[1] <- "Site ID"
colnames(pm25_table_18)[2] <- "City"
colnames(pm25_table_18)[3] <- "County"
colnames(pm25_table_18)[4] <- "Meth"
colnames(pm25_table_18)[5] <- "Num Cred Days"
colnames(pm25_table_18)[6] <- "1st Max"
colnames(pm25_table_18)[7] <- "2nd Max"
colnames(pm25_table_18)[8] <- "3rd Max"
colnames(pm25_table_18)[9] <- "4th Max"
colnames(pm25_table_18)[10] <- "98th Percentile Value"
colnames(pm25_table_18)[11] <- "WTD Arith Mean"

#add year and pollutant cols
pm25_table_18$Year <- c(2018)
pm25_table_18$Pollutant <- c("PM2.5")