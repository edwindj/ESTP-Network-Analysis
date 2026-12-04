library(cbsodataR)
library(data.table)


# =============================================================================
# === MIGRATION 
# =============================================================================
# Following table contains the number of persons that moved between pair of
# regions.

tableid <- "81734NED" 

meta <- cbs_get_meta(tableid)

migr <- cbs_get_data(tableid, Perioden = "2024JJ00")
setDT(migr)
setnames(migr, tolower(names(migr)))

# Only select migration between municipalitities
migr <- migr[substr(regiovanvestiging, 1, 2) == "GM" & 
  substr(regiovanvertrek, 1, 2) == "GM"]

# We don't need period
migr[, perioden := NULL]

# Translate column names
setnames(migr, "regiovanvestiging", "to")
setnames(migr, "regiovanvertrek", "from")
setnames(migr, "tussengemeentenverhuisdepersonen_1", "n")

# Add names to the from column
#m <- match(migr$from, meta$RegioVanVestiging$Key)
#stopifnot(all(!is.na(m)))
#migr[, from_name := meta$RegioVanVestiging$Title[m]]

# Add names to the to column
#m <- match(migr$to, meta$RegioVanVestiging$Key)
#stopifnot(all(!is.na(m)))
#migr[, to_name := meta$RegioVanVestiging$Title[m]]


# =============================================================================
# === MIGRATION TOTALS
# =============================================================================
# This table contains the number of persons that moved withing a region and the
# total number of persons that moved from an to a region. These might be needed
# as small values are not shown

tableid <- "60048ned" 

meta <- cbs_get_meta(tableid)

tot <- cbs_get_data(tableid, Perioden = "2024JJ00")
select <- c("RegioS", 
    "BinnenGemeentenVerhuisdePersonen_1", 
    "TussenGemeentenGevestigdePersonen_2",
    "TussenGemeentenVertrokkenPersonen_3")
tot <- tot[select]
setDT(tot)
setnames(tot, tolower(names(tot)))

# Only select migration between municipalitities
tot <- tot[substr(regios, 1, 2) == "GM"]

# Translate column names
setnames(tot, "regios", "municipality")
setnames(tot, "binnengemeentenverhuisdepersonen_1", "internalmigration")
setnames(tot, "tussengemeentengevestigdepersonen_2", "inflow")
setnames(tot, "tussengemeentenvertrokkenpersonen_3", "outflow")


# =============================================================================
# === POPULATION TOTALS
# =============================================================================


tableid <- "70072ned"

meta <- cbs_get_meta(tableid)

pop <- cbs_get_data(tableid, Perioden = "2024JJ00", select = c("Perioden", "RegioS", "TotaleBevolking_1"))
setDT(pop)
setnames(pop, tolower(names(pop)))

# We don't need period
pop[, perioden := NULL]

# Only select migration between municipalitities
pop <- pop[substr(regios, 1, 2) == "GM"]

# Only select regions with values; other regions are from other years
pop <- pop[!is.na(totalebevolking_1)]

# Translate column names
setnames(pop, "regios", "municipality")
setnames(pop, "totalebevolking_1", "population")

# =============================================================================
# === COMBINE
# =============================================================================

# Add figures from tot
pop <- merge(pop, tot, by = "municipality", all.x = TRUE)

# Add municipality name
m <- match(pop$municipality, meta$RegioS$Key)
stopifnot(all(!is.na(m)))
pop[, municipality_name := meta$RegioS$Title[m]]

# Only select records from migr that exist in 2024
migr <- migr[(to %in% pop$municipality) & (from %in% pop$municipality)]

# In migr when from == to n = 0; add values from pop
migr <- rbind(
  migr[from != to],
  pop[, .(from = municipality, to = municipality, n = internalmigration)]
  )
setkey(migr, from, to)

stopifnot(nrow(migr) == nrow(pop)^2)


fwrite(migr, "migration_2024.csv")
fwrite(pop, "migration_population_2024.csv")



