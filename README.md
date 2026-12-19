
<!-- README.md is generated from README.Rmd. Edit README.Rmd and knit it. -->

# geodatacat <img src="man/figures/logo.png" align="right" height="139" alt="geodatacat logo" />

<!-- badges: start -->

[![R-CMD-check](https://github.com/ehsanrahimi666/geodatacat/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/ehsanrahimi666/geodatacat/actions/workflows/R-CMD-check.yaml)
[![pkgdown](https://github.com/ehsanrahimi666/geodatacat/actions/workflows/pkgdown.yaml/badge.svg)](https://ehsanrahimi666.github.io/geodatacat/)
[![version](https://img.shields.io/badge/version-0.1.1-14524F)](https://github.com/ehsanrahimi666/geodatacat/releases)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25416037.svg)](https://doi.org/10.5281/zenodo.25416037)
[![license](https://img.shields.io/badge/license-MIT-E07A1F)](https://opensource.org/license/mit)
<!-- badges: end -->

**Search a global catalogue of geospatial datasets**

geodatacat finds datasets for geospatial analysis in a catalogue of
285,721 entries: satellite and aerial imagery, maps and GIS layers,
gridded climate, soil, terrain, water, ocean and land-cover data, lidar
and UAV surveys, population, boundaries, infrastructure, hazards,
pollution, energy and mobility layers, and georeferenced observation
networks. The entries come from data repositories (DataCite), NASA’s
Common Metadata Repository, Google Earth Engine, Microsoft Planetary
Computer, Copernicus, the Registry of Open Data on AWS, STAC APIs,
data.europa.eu, data.gov.au, the Humanitarian Data Exchange,
OpenTopography, OpenAerialMap, WorldPop, geoBoundaries and data papers.
Each entry gives a link (a DOI for most repository entries) and its
themes, data types, platforms, stated resolution, years covered,
bounding box, continents, licence and access route. Series group the
scenes, tiles, stations and per-place files of one product or publisher;
their 1,216,542 items can be listed.

Datasets about organisms (species occurrences, ranges and specimens) are
in the companion catalogue of biodiversity datasets and its package,
[biodatacat](https://github.com/ehsanrahimi666/biodatacat).

<img src="man/figures/workflow.png" alt="How the catalogue was built" width="100%" />

|                          |                                                                                                                                                                                                                                                                                            |
|--------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Catalogue**            | 285,721 entries (278,116 datasets, 3,848 series with 1,216,542 items, 3,658 supplementary files and 99 reference resources); 175,458 entries that are layers, products or observation networks form the core set                                                                           |
| **Search**               | Free text with phrases, `OR`, exclusions, wildcards and singular or plural forms; aliases that expand abbreviations (DEM, UAV, SAR, NDVI and others); DOIs of datasets and of related articles; several queries combined                                                                   |
| **Filters**              | Theme, data type, data kind, platform, continent, extent, bounding box (intersects, within or covering a study area), point, spatial resolution, publication years, years covered, source, host, licence, access route, record class, core set and overlap with the biodiversity catalogue |
| **Outputs**              | Ranked or sorted data frames, counts and summaries, maps of bounding boxes, series items, a browsable HTML table, CSV and GeoJSON files, and RIS and BibTeX records                                                                                                                        |
| **App**                  | `gd_app()`: the same search, filters and a map in an interactive app (needs shiny)                                                                                                                                                                                                         |
| **Beyond the catalogue** | `gd_live()` queries DataCite and STAC APIs for datasets registered after a release                                                                                                                                                                                                         |
| **Data**                 | The full catalogue is a Zenodo release (CC BY 4.0) that `gd_download()` fetches once and caches; an example subset of 2,479 entries ships with the package                                                                                                                                 |

## Installation

geodatacat needs R (\>= 4.1) and the jsonlite package; data.table makes
loading faster and the app needs shiny. It contains no compiled code.

``` r
install.packages("remotes")
remotes::install_github("ehsanrahimi666/geodatacat")
```

## Quick start

Download the full catalogue once (about 59 MB; the series items, about
49 MB, with `items = TRUE`); later sessions read the cached copy.

``` r
library(geodatacat)
gd_download(items = TRUE)
catalogue <- gd_catalogue()
```

Without the download, `gd_catalogue()` reads the example subset shipped
with the package. The examples below use that subset, so their counts
are small.

``` r
library(geodatacat)
cat <- gd_catalogue()
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
dem <- gd_search("DEM", data = cat)
nrow(dem)
#> [1] 44
head(dem[, c("title", "host", "resolution_m")], 3)
#>                                                                           title
#> 1 High Mountain Asia 8-meter DEMs Derived from Along-track Optical Imagery V001
#> 2                                  SPOT Stereo pair and DEM of Kathmandu Valley
#> 3        Canadian Digital Surface Model / Modèle numérique de surface du Canada
#>                                   host resolution_m
#> 1      NASA Common Metadata Repository           NA
#> 2      NASA Common Metadata Repository           NA
#> 3 Canadian Geospatial Data Collections        30.87
```

Layers that cover a whole study area, here South Korea, with a stated
resolution of 1 km or finer:

``` r
korea <- gd_filter(cat, bbox = c(124, 33, 131, 39), bbox_mode = "contains",
                   resolution = c(0, 1000), core = TRUE)
head(korea[, c("title", "resolution_m", "period_start", "period_end")], 3)
#>                                                                                                 title
#> 1                             GCOM-C/SGLI L2 Statistics-Land Surface Reflectance(RS03) (1-Month,250m)
#> 2                                                                               Global SRTM Landforms
#> 3 FAO GAUL 500m Simplified: Global Administrative Unit Layers 2025, Second-Level Administrative Units
#>   resolution_m period_start period_end
#> 1          250         2018       2018
#> 2           30         2006       2011
#> 3          500         2025       2025
```

Map the places covered by search results and export them for a GIS:

``` r
lidar <- gd_filter(cat, type = "lidar or point cloud")
gd_map(lidar, main = "Lidar and point-cloud datasets in the example subset")
```

<img src="man/figures/README-map-1.png" alt="" width="100%" />

``` r
gd_export(lidar, tempfile(fileext = ".geojson"))
#> 53 entries without a bounding box were not written.
```

Series entries summarise their items, which `gd_items()` lists:

``` r
s <- cat[cat$record_class == "series", ]
head(gd_items(s$entry_id[1])[, c("title", "year")], 3)
#> Reading the example series items shipped with the package; download all items once with gd_download(items = TRUE).
#>                                                                         title
#> 1 Radiosonde PS41/14951 during POLARSTERN cruise ARK-XII on 1996-07-13 10:05h
#> 2 Radiosonde PS41/14952 during POLARSTERN cruise ARK-XII on 1996-07-14 10:07h
#> 3 Radiosonde PS41/14953 during POLARSTERN cruise ARK-XII on 1996-07-15 10:01h
#>   year
#> 1 1997
#> 2 1997
#> 3 1997
```

`gd_summary()` counts entries by source type, theme, data type, extent,
continent, resolution, decade, licence and access; `gd_cite()` and
`gd_export()` write RIS and BibTeX records; `gd_browse()` writes a
sortable HTML table; `gd_vocabulary()` defines every value of the
classified columns.

## Citation

Please cite the catalogue and the package:

Rahimi, E. & Jung, C. (2026). A global catalogue of geospatial datasets
(Version 1.0.0) \[Data set\]. Zenodo.
<https://doi.org/10.5281/zenodo.25416037>

Rahimi, E. & Jung, C. (2026). geodatacat: Search a Global Catalogue of
Geospatial Datasets. R package version 0.1.1.
<https://github.com/ehsanrahimi666/geodatacat>

## Licence

The package is released under the MIT licence; the catalogue is released
under CC BY 4.0. The datasets listed in the catalogue remain with their
hosts under their own licences.
