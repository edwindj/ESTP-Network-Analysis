Internal migration Netherlands
================================================================================

This directory contains data on internal migration between municipalities in the
Netherlands for 2024 and 2025. 

The datasets `migration_<year>.csv` contain the migration for the given year. The
columns are:

- `to`: code of municipality people are moving to. Municipality codes start with
  'GM' followed by 4 digits. 
- `from`: code of the municipality people are moving from. 
- `n`: the number of persons moved in the given year.


The datasets `migration_population_<year>.csv` contain information on each of the
municipalities in each year. The columns are:

- `municipality`: the municipality code
- `population`: the population of the municipality at the beginning of the year. 
- `internalmigration`: the number of persons that moved within the municipality 
  (e.g. moves where 'from' and 'to' are the same). 
- `inflow`: the number of persons moved to the municipality from another 
  municipality. Note that the total flow calculated from `migration_<year>.csv` 
  could be smaller as in that file small numbers are not included to prevent
  disclosure.
- `outflow`: the number of persons moved from the municipality from another 
  municipality. Note that the total flow calculated from `migration_<year>.csv` 
  could be smaller as in that file small numbers are not included to prevent
  disclosure.
- `municipality_name`: the name of the municipality.

The maps of the municipalities for [2045](https://cartomap.github.io/nl/wgs84/gemeente_2024.geojson) and 
[2025](https://cartomap.github.io/nl/wgs84/gemeente_2025.geojson) can be found at <https://cartomap.github.io/nl/>. 
Look for 'Gemeente' or follow the previous links. They are available in both 
wgs84 projection (the regular lat-lon coordinates) - [2045](https://cartomap.github.io/nl/wgs84/gemeente_2024.geojson) and [2025](https://cartomap.github.io/nl/wgs84/gemeente_2025.geojson) -
and 'rijksdriehoekstelsel' (EPSG:28992) which is the default projection used in 
the Netherlands - [2024](https://cartomap.github.io/nl/rd/gemeente_2024.geojson) and
[2025](https://cartomap.github.io/nl/rd/gemeente_2025.geojson).

