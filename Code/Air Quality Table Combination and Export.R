library(tabulapdf)
library(here)
library(dplyr)
library(openxlsx)
library(tibble)
library(tidyr)
library(writexl)

#CO data
CO_table <- merge(CO_table_17, CO_table_18, all = TRUE)
CO_table <- merge(CO_table, CO_table_19, all = TRUE)
CO_table <- merge(CO_table, CO_table_20, all = TRUE)
CO_table <- merge(CO_table, CO_table_21, all = TRUE)
CO_table <- merge(CO_table, CO_table_22, all = TRUE)
CO_table <- merge(CO_table, CO_table_23, all = TRUE)

write.csv(CO_table, file = "codata.csv")

#SO2 data
SO2_table <- merge(SO2_table_17, SO2_table_18, all = TRUE)
SO2_table <- merge(SO2_table, SO2_table_19, all = TRUE)
SO2_table <- merge(SO2_table, SO2_table_20, all = TRUE)
SO2_table <- merge(SO2_table, SO2_table_21, all = TRUE)
SO2_table <- merge(SO2_table, SO2_table_22, all = TRUE)
SO2_table <- merge(SO2_table, SO2_table_23, all = TRUE)

write.csv(SO2_table, file = "so2data.csv")

#NO2 data
no2_table <- merge(no2_table_17, no2_table_18, all = TRUE)
no2_table <- merge(no2_table, no2_table_19, all = TRUE)
no2_table <- merge(no2_table, NO2_table_20, all = TRUE)
no2_table <- merge(no2_table, NO2_table_21, all = TRUE)
no2_table <- merge(no2_table, NO2_table_22, all = TRUE)
no2_table <- merge(no2_table, NO2_table_23, all = TRUE)

write.csv(no2_table, file = "no2data.csv")

#ozone1hr data
ozone1_table <- merge(ozone1_table_17, ozone1_table_18, all = TRUE)
ozone1_table <- merge(ozone1_table, ozone1_table_19, all = TRUE)
ozone1_table <- merge(ozone1_table, ozone1_table_20, all = TRUE)
ozone1_table <- merge(ozone1_table, ozone1_table_21, all = TRUE)
ozone1_table <- merge(ozone1_table, ozone1_table_22, all = TRUE)
ozone1_table <- merge(ozone1_table, ozone1_table_23, all = TRUE)

write.csv(ozone1_table, file = "ozone1data.csv")

#ozone8hr data
ozone8_table <- merge(ozone8_table_17, ozone8_table_18, all = TRUE)
ozone8_table <- merge(ozone8_table, ozone8_table_19, all = TRUE)
ozone8_table <- merge(ozone8_table, ozone8_table_20, all = TRUE)
ozone8_table <- merge(ozone8_table, ozone8_table_21, all = TRUE)
ozone8_table <- merge(ozone8_table, ozone8_table_22, all = TRUE)
ozone8_table <- merge(ozone8_table, ozone8_table_23, all = TRUE)

write.csv(ozone8_table, file = "ozone8data.csv")

#pm10 data
pm10_table <- merge(pm10_table_17, pm10_table_18, all = TRUE)
pm10_table <- merge(pm10_table, pm10_table_19, all = TRUE)
pm10_table <- merge(pm10_table, pm10_table_20, all = TRUE)
pm10_table <- merge(pm10_table, pm10_table_21, all = TRUE)
pm10_table <- merge(pm10_table, pm10_table_22, all = TRUE)
pm10_table <- merge(pm10_table, pm10_table_23, all = TRUE)

write.csv(pm10_table, file = "pm10data.csv")

#pm25 data
pm25_table <- merge(pm25_table_17, pm25_table_18, all = TRUE)
pm25_table <- merge(pm25_table, pm25_table_19, all = TRUE)
pm25_table <- merge(pm25_table, pm25_table_20, all = TRUE)
pm25_table <- merge(pm25_table, pm25_table_21, all = TRUE)
pm25_table <- merge(pm25_table, pm25_table_22, all = TRUE)
pm25_table <- merge(pm25_table, pm25_table_23, all = TRUE)

write.csv(pm25_table, file = "pm25data.csv")

