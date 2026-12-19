# Finding geospatial datasets with geodatacat

geodatacat searches a catalogue of datasets for geospatial analysis:
satellite and aerial imagery, maps and GIS layers, gridded climate,
soil, terrain, water, ocean and land-cover data, lidar and UAV surveys,
population, boundaries, infrastructure, hazards and observation
networks. Each entry is a dataset, a collection, or a series that groups
the scenes, tiles, stations or per-place files of one product or
publisher.

This vignette uses the example subset shipped with the package. The full
catalogue is downloaded once with
[`gd_download()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_download.md);
afterwards
[`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md)
reads the cached copy.

``` r

library(geodatacat)
cat <- gd_catalogue()
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
gd_summary(cat, top = 5)
#> 2,479 entries (1,668 in the core set), 10,204 records, published 1830-2026
#> 
#> Source types: repository (1,244), data portal (318), agency catalogue (300), cloud platform (300), specialist archive (158)
#> 
#> Themes: climate and weather (620), oceans and coasts (434), water and hydrology (361), imagery and base maps (276), atmosphere and air quality (268)
#> 
#> Data types: gridded data (716), satellite product (477), map (259), station or observation network (219), aerial or UAV imagery (218)
#> 
#> Data kinds: layer or product (1,587), site or campaign data (704), observation network (188)
#> 
#> Extents: regional (1,399), not stated (591), global (336), multi-continent (153)
#> 
#> Continents and oceans: Europe (929), North America (763), Asia (581), Africa (523), South America (486)
#> 
#> Resolution: not stated (2,031), <1 m (168), 1-10 km (72), 10-100 m (71), >10 km (66)
#> 
#> Decades: 1830s (1), 1850s (1), 1860s (1), 1880s (1), 1890s (1), 1900s (1), 1950s (1), 1960s (1), 1970s (10), 1980s (5), 1990s (19), 2000s (115), 2010s (448), 2020s (1,158), not stated (716)
#> 
#> Licences: not stated (1,123), CC BY (any) (807), other (318), CC0 or public domain (144), CC BY-NC (any) (52)
#> 
#> Access: open download (1,111), see link (1,029), web service (189), cloud platform (92), free registration (51)
```

## Searching

Free text follows a small syntax: words must all appear,
`"quoted phrases"` are matched as written, `OR` joins alternatives, `-`
excludes a word and `*` matches any ending. Common abbreviations are
expanded: `"DEM"` also finds digital terrain and surface models (see
`gd_vocabulary("aliases")`).

``` r

dem <- gd_search("DEM", data = cat)
head(dem[, c("title", "host", "resolution_m")], 5)
#>                                                                                          title
#> 1                High Mountain Asia 8-meter DEMs Derived from Along-track Optical Imagery V001
#> 2                                                 SPOT Stereo pair and DEM of Kathmandu Valley
#> 3                       Canadian Digital Surface Model / Modèle numérique de surface du Canada
#> 4 European Digital Elevation Model (EU-DEM) - FGI GeoCubes Europe COG in EPSG:3035 (AquaInfra)
#> 5                                                        Global LiDAR Lowland DTM (GLL_DTM_v1)
#>                                   host resolution_m
#> 1      NASA Common Metadata Repository           NA
#> 2      NASA Common Metadata Repository           NA
#> 3 Canadian Geospatial Data Collections        30.87
#> 4               Paituli STAC (Finland)           NA
#> 5                        Mendeley Data      5000.00
floods <- gd_search(c("flood*", "satellite"), combine = "all", data = cat)
nrow(floods)
#> [1] 5
```

## Filtering by theme, data type, place, resolution and time

Filters can be applied to the catalogue or to search results. Bounding
boxes are compared on the longitude circle, so boxes that cross the
antimeridian and longitudes given from 0 to 360 are handled.

``` r

korea <- gd_filter(cat, bbox = c(124, 33, 131, 39), bbox_mode = "contains", core = TRUE)
nrow(korea)
#> [1] 186
fine <- gd_filter(cat, type = "gridded data", resolution = c(0, 1000), period = c(2000, 2020))
head(fine[, c("title", "resolution_m", "period_start", "period_end")], 5)
#>                                                                                                                                                    title
#> 1                                                                   South African Land Cover 2018 Class E Commercial Agriculture Resampled to a 1km Grid
#> 2 Digital soil mapping predicted on mid-infrared (MIR) spectroscopy measurements in North-Western Kurdistan region, Iraq (netCDF and GeoTIFF files) V2.0
#> 3                                                                  Terrestrial laser scans on Hammarryggen Ice Rise, Dronning Maud Land, East Antarctica
#> 4                                                                                          Kite Aerial Photography NIMS grid Imnavait Creek, Alaska 2013
#> 5                                                                                       Grassland 2017 - Present (raster 10m), Europe, yearly, Nov. 2024
#>   resolution_m period_start period_end
#> 1       1000.0         2018       2018
#> 2         25.0         2017       2023
#> 3          0.1         2018       2019
#> 4         70.0         2013       2013
#> 5         10.0         2017       2024
```

## Series and their items

Series entries group items with their own records, such as the yearly
files of a tide-gauge station or the plans of one municipality.
[`gd_items()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_items.md)
lists them (with the full release after `gd_download(items = TRUE)`).

``` r

s <- cat[cat$record_class == "series", ]
head(s[, c("title", "n_records")], 3)
#>                                                                                 title
#> 1201                           Radiosonde […] during POLARSTERN cruise ARK-XII on […]
#> 1202 Hourly delayed mode sea level from coastal tide gauge station Christmas-B in […]
#> 1203   Hourly delayed mode sea level from coastal tide gauge station Ketchikan in […]
#>      n_records
#> 1201       110
#> 1202        25
#> 1203        50
head(gd_items(s$entry_id[1])[, c("title", "link")], 3)
#> Reading the example series items shipped with the package; download all items once with gd_download(items = TRUE).
#>                                                                         title
#> 1 Radiosonde PS41/14951 during POLARSTERN cruise ARK-XII on 1996-07-13 10:05h
#> 2 Radiosonde PS41/14952 during POLARSTERN cruise ARK-XII on 1996-07-14 10:07h
#> 3 Radiosonde PS41/14953 during POLARSTERN cruise ARK-XII on 1996-07-15 10:01h
#>                                     link
#> 1 https://doi.org/10.1594/pangaea.381537
#> 2 https://doi.org/10.1594/pangaea.381538
#> 3 https://doi.org/10.1594/pangaea.381539
```

## Maps, exports and citations

``` r

gd_map(gd_filter(cat, type = "lidar or point cloud"), main = "Lidar and point-cloud datasets")
```

![](geodatacat_files/figure-html/unnamed-chunk-6-1.png)

[`gd_export()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_export.md)
writes CSV, GeoJSON (one polygon per bounding box, for GIS software),
RIS or BibTeX;
[`gd_cite()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_cite.md)
returns citation records;
[`gd_browse()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_browse.md)
writes a sortable HTML table and
[`gd_app()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_app.md)
starts an interactive search app.

``` r

f <- tempfile(fileext = ".geojson")
gd_export(utils::head(korea, 50), f)
```

## Beyond the release

[`gd_live()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_live.md)
queries the DataCite API and STAC APIs for datasets registered after a
release; its results are not screened or classified.
