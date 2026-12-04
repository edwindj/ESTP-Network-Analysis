Network of train stops
==========================================================================

The train stations are in `train_europe_stops.csv`. Data is in CSV format, 
UTF-8 encoding and has the following columns:

- `station_id`: id of the station; integer.
- `station_name`: name of the station
- `lat`, `lon`: coordinate of station


`train_europe_routes.csv` contains the train routes. Each route is one continuous
train line. Different routes can follow the same set of tracks/same set of stops. 
Each route has one or more lines in the file.

- `src`: id of station
- `dst`: id of station; train is going from `src` to `dst`
- `route_id`: id of the route. All records with the same id belong to the same route. 
- `service`: name of the route
- `operator`: train operator of the route
- `network`: rail network used by the route
- `interval`: frequency with which the route operates (many missing values and
  various ways of coding this).

`train_europe_edges.csv` condensed version of the data above: only contains the edges
between the stations. The column `nroutes` contains the number of routes going over this
edge. Note that the edges are purely determined using the stations not by the actual 
rail tracks. So it could be that route A going from X to Y and route B going from X to Y 
follow a completely different route, but since they travel between the same two stations they
are one edge with `nroutes` equal to 2. 





Data set is extracted from OpenstreetMap. Code for generating the dataset can
be found [here](https://codeberg.org/djvanderlaan/openstreetmap). 
