# Items of series entries

Returns the items (scenes, tiles, stations, years or per-place files) of
series entries: each item with its source, identifier, DOI, title, link
and year. Series group the records of one product or publisher (see
[`gd_vocabulary()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_vocabulary.md)
for the rules). The full list of items is read from the file downloaded
with `gd_download(items = TRUE)`; without it, the example items shipped
with the package are used.

## Usage

``` r
gd_items(x, path = NULL)
```

## Arguments

- x:

  Entry identifiers (such as `"GDC0012345"`) or a data frame of
  catalogue entries (its series entries are used).

- path:

  Optional path to a series-items file.

## Value

A data frame with the columns `entry_id`, `source`, `source_id`, `doi`,
`title`, `link` and `year`.

## Examples

``` r
cat <- gd_catalogue()
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
series <- cat[cat$record_class == "series", ]
head(gd_items(series$entry_id[1]))
#> Reading the example series items shipped with the package; download all items once with gd_download(items = TRUE).
#>     entry_id   source              source_id                    doi
#> 1 GDC0211868 datacite 10.1594/pangaea.381537 10.1594/pangaea.381537
#> 2 GDC0211868 datacite 10.1594/pangaea.381538 10.1594/pangaea.381538
#> 3 GDC0211868 datacite 10.1594/pangaea.381539 10.1594/pangaea.381539
#> 4 GDC0211868 datacite 10.1594/pangaea.381540 10.1594/pangaea.381540
#> 5 GDC0211868 datacite 10.1594/pangaea.381541 10.1594/pangaea.381541
#> 6 GDC0211868 datacite 10.1594/pangaea.381542 10.1594/pangaea.381542
#>                                                                         title
#> 1 Radiosonde PS41/14951 during POLARSTERN cruise ARK-XII on 1996-07-13 10:05h
#> 2 Radiosonde PS41/14952 during POLARSTERN cruise ARK-XII on 1996-07-14 10:07h
#> 3 Radiosonde PS41/14953 during POLARSTERN cruise ARK-XII on 1996-07-15 10:01h
#> 4 Radiosonde PS41/14954 during POLARSTERN cruise ARK-XII on 1996-07-16 10:28h
#> 5 Radiosonde PS41/14955 during POLARSTERN cruise ARK-XII on 1996-07-17 10:37h
#> 6 Radiosonde PS41/14956 during POLARSTERN cruise ARK-XII on 1996-07-18 10:33h
#>                                     link year
#> 1 https://doi.org/10.1594/pangaea.381537 1997
#> 2 https://doi.org/10.1594/pangaea.381538 1997
#> 3 https://doi.org/10.1594/pangaea.381539 1997
#> 4 https://doi.org/10.1594/pangaea.381540 1997
#> 5 https://doi.org/10.1594/pangaea.381541 1997
#> 6 https://doi.org/10.1594/pangaea.381542 1997
```
