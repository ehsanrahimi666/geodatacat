# Open the links of catalogue entries

Opens the links (DOI addresses, catalogue pages or download addresses)
of selected entries in the default browser.

## Usage

``` r
gd_open(x, rows = 1, max = 10)
```

## Arguments

- x:

  A data frame from
  [`gd_search()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_search.md),
  [`gd_filter()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_filter.md)
  or
  [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).

- rows:

  Row numbers of the entries to open.

- max:

  Maximum number of pages opened at once.

## Value

The links, invisibly.

## Examples

``` r
if (FALSE) { # \dontrun{
gd_open(gd_search("lidar"), rows = 1:3)
} # }
```
