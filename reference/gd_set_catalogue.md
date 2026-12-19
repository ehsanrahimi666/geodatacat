# Register a full catalogue release

Copies a catalogue file, or downloads it from a URL, into the user cache
so that
[`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md)
reads it by default.
[`gd_download()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_download.md)
does the same for the releases deposited on Zenodo and checks their
checksums.

## Usage

``` r
gd_set_catalogue(source)
```

## Arguments

- source:

  Path or URL of the catalogue release (`catalogue.csv.gz`).

## Value

The path of the cached file, invisibly.

## Examples

``` r
if (FALSE) { # \dontrun{
gd_set_catalogue("catalogue.csv.gz")
} # }
```
