# Load the catalogue of geospatial datasets

Reads a catalogue release (one row per dataset, collection or series).
The full release is downloaded once with
[`gd_download()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_download.md)
(or registered from a local copy with
[`gd_set_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_set_catalogue.md))
and read from the user cache afterwards. Without a cached release, the
example subset shipped with the package is read and a message says so.

## Usage

``` r
gd_catalogue(path = NULL)
```

## Arguments

- path:

  Optional path to a catalogue CSV file (plain or gzip-compressed).

## Value

A data frame with one row per entry. Numeric columns (`n_records`,
`year`, `resolution_m`, `period_start`, `period_end`, `west`, `south`,
`east`, `north`, `citations`, `views`, `downloads`) are numbers and
`core` and `in_biodiversity_catalogue` are logical.

## Details

Columns that hold several values (`themes`, `data_types`, `platforms`,
`regions`, `member_dois`, `related_paper_dois`, `sources`) separate them
with semicolons; a semicolon inside a DOI is written as `%3B`, as in DOI
links.
[`gd_vocabulary()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_vocabulary.md)
lists the values of the classified columns with their definitions.
Bounding boxes (`west`, `south`, `east`, `north`) are in decimal degrees
as published by the source; some sources give longitudes from 0 to 360,
which
[`gd_filter()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_filter.md)
and
[`gd_map()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_map.md)
handle.

## Examples

``` r
cat <- gd_catalogue()
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
nrow(cat)
#> [1] 2479
table(cat$record_class)
#> 
#>            dataset reference resource             series         supplement 
#>               2242                 99                120                 18 
```
