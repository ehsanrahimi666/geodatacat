# Order catalogue entries

Order catalogue entries

## Usage

``` r
gd_sort(
  x,
  by = c("rank", "newest", "oldest", "citations", "downloads", "resolution", "title")
)
```

## Arguments

- x:

  A data frame from
  [`gd_search()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_search.md),
  [`gd_filter()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_filter.md)
  or
  [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).

- by:

  "rank" (rank, then entries of agency catalogues and cloud platforms,
  then citations and downloads, then newest; entries without a rank get
  one from the core set and record class), "newest", "oldest",
  "citations", "downloads", "resolution" (finest first) or "title".
  Entries without the value sorted on come last.

## Value

`x` in the requested order.

## Examples

``` r
x <- gd_search("land cover", data = gd_catalogue())
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
head(gd_sort(x, "resolution")$resolution_m)
#> [1] 0.20 2.00 4.78 5.00 5.00 5.80
```
