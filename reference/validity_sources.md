# Prediction sets used for the genetic target validity axis

Lists each prediction set with its publication, Zenodo record, file,
size, MD5 checksum and licence.

## Usage

``` r
validity_sources()
```

## Value

A data frame with one row per source.

## Examples

``` r
validity_sources()[, c("source", "score", "record_doi", "license")]
#>    source   score              record_doi   license
#> 1   mlgps  ML-GPS 10.5281/zenodo.14905752 CC BY 4.0
#> 2 raregps RareGPS 10.5281/zenodo.17689651 CC BY 4.0
```
