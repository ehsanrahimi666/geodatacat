# Find datasets beyond the catalogue release with live queries

Queries the DataCite REST API (titles, subjects and descriptions of
datasets, collections and images) and the collections of a STAC API
(such as Microsoft Planetary Computer or any API listed in STAC Index)
for datasets that a catalogue release does not hold, for example
datasets registered after the release. Records already in the catalogue
(by DOI, or for STAC by collection address) are dropped. Results are not
screened or classified: check them before use. An internet connection is
needed.

## Usage

``` r
gd_live(
  query,
  n = 100,
  data = gd_catalogue(),
  source = "datacite",
  stac_api = "https://planetarycomputer.microsoft.com/api/stac/v1"
)
```

## Arguments

- query:

  A single search string (words or a quoted phrase).

- n:

  Maximum number of records per source (DataCite: at most 1,000).

- data:

  A catalogue data frame, by default
  [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).

- source:

  "datacite", "stac" or both.

- stac_api:

  Address of a STAC API (its root, without `/collections`).

## Value

A data frame with the columns `source`, `doi`, `title`, `year`,
`publisher`, `link` and `status` ("not in release").

## Examples

``` r
if (FALSE) { # \dontrun{
gd_live("glacier velocity", n = 50)
gd_live("sentinel", source = "stac")
} # }
```
