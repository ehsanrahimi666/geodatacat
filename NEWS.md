# geodatacat 0.1.1

* `gd_catalogue()` and `gd_items()` read the compressed catalogue files with data.table also when
  R.utils is not installed (data.table needs R.utils to read gzip files directly).

# geodatacat 0.1.0

* First release, for release 1.0.0 of the catalogue (Zenodo, https://doi.org/10.5281/zenodo.25416037).
* Search by free text, aliases and DOI (`gd_search()`, `gd_doi()`); filters by theme, data type, data kind,
  platform, continent, extent, bounding box, point, resolution, years, source, host, licence and access
  (`gd_filter()`); series items (`gd_items()`); maps (`gd_map()`); counts and summaries (`gd_count()`,
  `gd_summary()`); HTML, CSV, GeoJSON, RIS and BibTeX outputs (`gd_browse()`, `gd_export()`, `gd_cite()`); an
  interactive app (`gd_app()`); live queries of DataCite and STAC APIs (`gd_live()`).
