# Count catalogue entries

Counts entries by the values of a column; columns that hold several
values separated by semicolons (`themes`, `data_types`, `platforms`,
`regions`, `sources`) count an entry once for each value.
`by = "decade"` counts publication decades and `by = "records"` sums the
records behind the entries (series items and merged versions) by source
type.

## Usage

``` r
gd_count(x, by = "themes")
```

## Arguments

- x:

  A data frame from
  [`gd_search()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_search.md),
  [`gd_filter()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_filter.md)
  or
  [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).

- by:

  A column name, `"decade"` or `"records"`.

## Value

A data frame with the values and the number of entries (`entries`).

## Examples

``` r
cat <- gd_catalogue()
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
gd_count(cat, "themes")
#>                                           themes entries
#> 1                            climate and weather     620
#> 2                              oceans and coasts     434
#> 3                            water and hydrology     361
#> 4                          imagery and base maps     276
#> 5                     atmosphere and air quality     268
#> 6  planning, protected areas and land management     201
#> 7                         vegetation and forests     182
#> 8                   transport and infrastructure     177
#> 9                                natural hazards     168
#> 10                         terrain and elevation     157
#> 11                    population and settlements     137
#> 12                      snow, ice and permafrost     136
#> 13                        geology and geophysics     135
#> 14                                   agriculture     125
#> 15                         boundaries and places     117
#> 16                       land cover and land use     114
#> 17                                          soil      94
#> 18                       bathymetry and seafloor      65
#> 19                     socio-economic and health      64
#> 20                          energy and resources      57
#> 21                         mobility and movement      23
#> 22                                  not assigned     190
gd_count(cat, "decade")
#>        decade entries
#> 1       1830s       1
#> 2       1850s       1
#> 3       1860s       1
#> 4       1880s       1
#> 5       1890s       1
#> 6       1900s       1
#> 7       1950s       1
#> 8       1960s       1
#> 9       1970s      10
#> 10      1980s       5
#> 11      1990s      19
#> 12      2000s     115
#> 13      2010s     448
#> 14      2020s    1158
#> 15 not stated     716
```
