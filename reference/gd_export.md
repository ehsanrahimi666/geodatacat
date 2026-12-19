# Export catalogue entries

Writes entries as a table (CSV or tab-separated), as citation records
(RIS or BibTeX, see
[`gd_cite()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_cite.md))
or as GeoJSON, in which each entry with a bounding box is a polygon
feature carrying its main fields, for use in GIS software.

## Usage

``` r
gd_export(x, file, format = NULL)
```

## Arguments

- x:

  A data frame of catalogue entries.

- file:

  Output file. The format is taken from its extension (`.csv`, `.tsv`,
  `.txt`, `.ris`, `.bib`, `.geojson` or `.json`) unless `format` is
  given.

- format:

  "csv", "tsv", "ris", "bibtex" or "geojson".

## Value

The file path, invisibly.

## Examples

``` r
cat <- gd_catalogue()
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
f <- tempfile(fileext = ".geojson")
gd_export(gd_filter(cat, type = "elevation model"), f)
#> 16 entries without a bounding box were not written.
```
