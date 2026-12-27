# Data

CSV versions of the datasets from the previous lab package (StatCompLab):

| File | Rows | Columns | Used for |
|---|---|---|---|
| filament1.csv | 86 | 5 | 3D printer filament (prediction, scores) |
| ghcnd_stations.csv | 8 | 5 | Scottish weather stations |
| ghcnd_values.csv.gz | 502,901 | 7 | Daily weather values (gzip; `read.csv()` reads it directly) |

In a page with live cells, list the file under `resources:` in the YAML header and read it with
`read.csv("../data/filament1.csv")` (static chunks) or as described in the quarto-live docs (live cells).
