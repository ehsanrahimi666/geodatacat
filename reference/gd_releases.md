# Catalogue releases available for download

Lists the catalogue releases deposited on Zenodo, with the DOI, the
download addresses, sizes and MD5 checksums of the catalogue file and of
the file of series items.

## Usage

``` r
gd_releases()
```

## Value

A data frame with one row per release and the columns `version`, `date`,
`doi`, `url`, `bytes`, `md5`, `items_url`, `items_bytes`, `items_md5`,
`entries` and `core_entries`.

## Examples

``` r
gd_releases()
#>   version       date                     doi
#> 1   1.0.0 2026-12-19 10.5281/zenodo.25416037
#>                                                                     url
#> 1 https://zenodo.org/records/25416037/files/catalogue.csv.gz?download=1
#>      bytes                              md5
#> 1 59405444 8bdd1b992f39adeaaa139234c108cbd9
#>                                                                  items_url
#> 1 https://zenodo.org/records/25416037/files/series_items.csv.gz?download=1
#>   items_bytes                        items_md5 entries core_entries datasets
#> 1    48573888 901f1198762ca968472749617dc130c3  285721       175458   278116
#>   series series_items supplements reference_resources
#> 1   3848      1216542        3658                  99
```
