library(data.table)
library(arrow)
library(dplyr)

wtn <- fread("datasets/world_trade_network/BACI_HS22_Y2024_V202601.csv")
wtn <- wtn[, .(i,j,k, v)]
countries <- fread("datasets/world_trade_network/country_codes_V202601.csv")
products <- fread("datasets/world_trade_network/product_codes_HS22_V202601.csv")
hs22 <- fread("datasets/world_trade_network/raw/harmonized-system.csv")

wtn |> 
  mutate(
    s = 
    scode = sprintf("%06d", code),
    code_2l = substr(scode, 1,2),
    code_4l = substr(scode, 1,4),
  ) |> 
  glimpse()
