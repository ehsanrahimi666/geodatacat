# Search the catalogue

Finds entries by free text, by a search alias or by DOI, and ranks them.

## Usage

``` r
gd_search(
  query,
  data = gd_catalogue(),
  fields = c("title", "keywords", "description"),
  combine = c("any", "all"),
  aliases = TRUE,
  regex = FALSE,
  sort = "rank"
)
```

## Arguments

- query:

  One or more character strings.

- data:

  A catalogue data frame, by default
  [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).

- fields:

  Columns searched: by default `title`, `keywords` and `description`;
  use `"title"` alone for fewer, more precise results, or add others
  such as `publisher`, `host` or `platforms`.

- combine:

  With several queries, "any" or "all".

- aliases:

  Logical. Expand search aliases.

- regex:

  Logical. Read queries as regular expressions.

- sort:

  Order of the results: "rank" (default), "newest", "oldest",
  "citations", "downloads", "resolution" (finest first) or "title"; see
  [`gd_sort()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_sort.md).

## Value

A data frame of matching entries with added `match` ("DOI", "alias" or
"text"), `in_title` (whether the query was found in the title) and
`rank` columns, and a `query` column when several queries are given.

## Details

A query is read in this order:

- **DOIs** (`10.` followed by a prefix and a suffix, with or without a
  `doi.org` address or `doi:`) return the entries with that DOI as their
  own DOI, as a merged version, copy or part, or as the DOI of a related
  article; see
  [`gd_doi()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_doi.md).

- **Search aliases** listed by `gd_vocabulary("aliases")`: abbreviations
  and common names of data types and variables (such as "DEM", "lidar",
  "UAV", "NDVI", "land cover", "precipitation" or "nighttime lights")
  are expanded to the words that datasets use for them, so that "DEM"
  also finds digital terrain and surface models. Set `aliases = FALSE`
  to search the words as written.

- **Free text** follows a simple syntax: words must all appear (in any
  order and without regard to case; singular and plural forms are
  matched); `"quoted phrases"` must appear as written; `OR` (in
  capitals) between two terms accepts either; a term preceded by `-`
  must not appear; `*` at the end of a word matches any ending
  (`glacier*`). With `regex = TRUE` the query is a Perl-compatible
  regular expression instead.

Several queries can be given at once: `combine = "any"` returns the
entries found by any of them and `combine = "all"` those found by all of
them (for example `c("flood*", "Sentinel-1")`).

Results are ranked: 1, DOI matches, and entries of the core set and
reference resources found in the title; 2, other entries found in the
title; 3, entries of the core set found only in keywords or
descriptions; 4, other entries found only in keywords or descriptions;
5, supplementary files of publications. Within a rank, entries of agency
catalogues and cloud platforms (the producers' and platforms'
collections) come first, then entries with more citations and downloads,
then newer entries; see
[`gd_sort()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_sort.md)
for other orders. Narrow the results with
[`gd_filter()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_filter.md)
(theme, data type, place, bounding box, resolution, period, licence and
more).

## Examples

``` r
cat <- gd_catalogue()
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
dem <- gd_search("DEM", data = cat)
floods <- gd_search(c("flood*", "Sentinel-1"), combine = "all", data = cat)
#> No entries for 'flood*' / 'Sentinel-1' in this catalogue release.
rain <- gd_search('"precipitation" OR rainfall -station*', data = cat)
```
