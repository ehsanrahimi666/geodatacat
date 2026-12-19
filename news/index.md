# Changelog

## geodatacat 0.1.1

- [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md)
  and
  [`gd_items()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_items.md)
  read the compressed catalogue files with data.table also when R.utils
  is not installed (data.table needs R.utils to read gzip files
  directly).

## geodatacat 0.1.0

- First release, for release 1.0.0 of the catalogue (Zenodo,
  <https://doi.org/10.5281/zenodo.25416037>).
- Search by free text, aliases and DOI
  ([`gd_search()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_search.md),
  [`gd_doi()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_doi.md));
  filters by theme, data type, data kind, platform, continent, extent,
  bounding box, point, resolution, years, source, host, licence and
  access
  ([`gd_filter()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_filter.md));
  series items
  ([`gd_items()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_items.md));
  maps
  ([`gd_map()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_map.md));
  counts and summaries
  ([`gd_count()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_count.md),
  [`gd_summary()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_summary.md));
  HTML, CSV, GeoJSON, RIS and BibTeX outputs
  ([`gd_browse()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_browse.md),
  [`gd_export()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_export.md),
  [`gd_cite()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_cite.md));
  an interactive app
  ([`gd_app()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_app.md));
  live queries of DataCite and STAC APIs
  ([`gd_live()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_live.md)).
