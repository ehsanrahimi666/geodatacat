# Browse entries in a web browser

Writes the entries to a self-contained HTML page with a link for every
entry, a box that filters the rows as you type and columns that sort
when their header is clicked, and opens it in the default browser.

## Usage

``` r
gd_browse(x, file = NULL, max = 2000, open = interactive())
```

## Arguments

- x:

  A data frame from
  [`gd_search()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_search.md),
  [`gd_filter()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_filter.md)
  or
  [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).

- file:

  Path of the HTML file; by default a temporary file.

- max:

  Maximum number of entries written (the first ones in the current
  order).

- open:

  Logical. Open the page in the browser.

## Value

The path of the HTML file, invisibly.

## Examples

``` r
f <- gd_browse(gd_search("lidar", data = gd_catalogue()), open = FALSE)
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
file.exists(f)
#> [1] TRUE
```
