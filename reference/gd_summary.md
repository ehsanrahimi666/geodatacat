# Summarise catalogue entries

Counts entries by source type, theme, data type, data kind, extent,
region, resolution class, decade, licence and access route.

## Usage

``` r
gd_summary(x, top = 8)
```

## Arguments

- x:

  A data frame from
  [`gd_search()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_search.md),
  [`gd_filter()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_filter.md)
  or
  [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).

- top:

  Number of values printed per table.

## Value

An object of class `gd_summary` (a list of tables), printed as a short
report.

## Examples

``` r
gd_summary(gd_catalogue())
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
#> 2,479 entries (1,668 in the core set), 10,204 records, published 1830-2026
#> 
#> Source types: repository (1,244), data portal (318), agency catalogue (300), cloud platform (300), specialist archive (158), reference resource (99), data paper (60)
#> 
#> Themes: climate and weather (620), oceans and coasts (434), water and hydrology (361), imagery and base maps (276), atmosphere and air quality (268), planning, protected areas and land management (201), vegetation and forests (182), transport and infrastructure (177)
#> 
#> Data types: gridded data (716), satellite product (477), map (259), station or observation network (219), aerial or UAV imagery (218), web map service (211), vector layer (148), model output (122)
#> 
#> Data kinds: layer or product (1,587), site or campaign data (704), observation network (188)
#> 
#> Extents: regional (1,399), not stated (591), global (336), multi-continent (153)
#> 
#> Continents and oceans: Europe (929), North America (763), Asia (581), Africa (523), South America (486), Oceania (447), Antarctica (415), oceans (123)
#> 
#> Resolution: not stated (2,031), <1 m (168), 1-10 km (72), 10-100 m (71), >10 km (66), 100 m-1 km (43), 1-10 m (28)
#> 
#> Decades: 1830s (1), 1850s (1), 1860s (1), 1880s (1), 1890s (1), 1900s (1), 1950s (1), 1960s (1), 1970s (10), 1980s (5), 1990s (19), 2000s (115), 2010s (448), 2020s (1,158), not stated (716)
#> 
#> Licences: not stated (1,123), CC BY (any) (807), other (318), CC0 or public domain (144), CC BY-NC (any) (52), other open licence (28), proprietary or restricted (7)
#> 
#> Access: open download (1,111), see link (1,029), web service (189), cloud platform (92), free registration (51), restricted or embargoed (6), closed (1)
```
