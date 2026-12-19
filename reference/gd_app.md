# Search the catalogue in an interactive app

Starts a Shiny app in the browser: type words, a search alias or a DOI
(with the syntax of
[`gd_search()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_search.md)),
narrow the results by theme, data type, platform, region, bounding box,
resolution, period, licence and access, look at them on a map, open the
datasets, and download the results as CSV, GeoJSON or citation records
(RIS or BibTeX). The app uses the cached catalogue release (see
[`gd_download()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_download.md))
or, without one, the example subset. Needs the shiny package.

## Usage

``` r
gd_app(data = gd_catalogue(), launch = interactive(), ...)
```

## Arguments

- data:

  A catalogue data frame, by default
  [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).

- launch:

  Logical. Start the app; with `FALSE`, the app object is returned
  without starting it.

- ...:

  Further arguments passed to
  [`shiny::runApp()`](https://rdrr.io/pkg/shiny/man/runApp.html).

## Value

The app object (invisibly when started).

## Examples

``` r
if (FALSE) { # \dontrun{
gd_app()
} # }
```
