# Values of the classified columns

Lists the values used in the classified columns of the catalogue
(themes, data types, data kinds, platforms, resolution classes, extents,
regions, licence classes, access routes, record classes and source
types) with their definitions, and the search aliases understood by
[`gd_search()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_search.md).

## Usage

``` r
gd_vocabulary(field = NULL)
```

## Arguments

- field:

  Optional name of one column (for example `"themes"`).

## Value

A data frame with the columns `field`, `value` and `definition`.

## Examples

``` r
gd_vocabulary("themes")
#>     field                                         value
#> 1  themes                       land cover and land use
#> 2  themes                        vegetation and forests
#> 3  themes                                   agriculture
#> 4  themes                                          soil
#> 5  themes                        geology and geophysics
#> 6  themes                         terrain and elevation
#> 7  themes                       bathymetry and seafloor
#> 8  themes                           climate and weather
#> 9  themes                    atmosphere and air quality
#> 10 themes                           water and hydrology
#> 11 themes                      snow, ice and permafrost
#> 12 themes                             oceans and coasts
#> 13 themes                               natural hazards
#> 14 themes                    population and settlements
#> 15 themes                         boundaries and places
#> 16 themes                  transport and infrastructure
#> 17 themes                     socio-economic and health
#> 18 themes                          energy and resources
#> 19 themes planning, protected areas and land management
#> 20 themes                         mobility and movement
#> 21 themes                         imagery and base maps
#> 22 themes                                  not assigned
#>                                                                                                              definition
#> 1                                                   Land cover and land use maps, impervious surfaces and built-up area
#> 2                      Vegetation, forests, tree cover, canopy, vegetation indices, biomass, phenology and habitat maps
#> 3                                                    Crops, cropland, irrigation, farms, pastures, livestock and yields
#> 4                                                                               Soil properties, soil maps and pedology
#> 5                   Geology, lithology, geophysical and geochemical surveys, faults, seismicity, volcanoes and minerals
#> 6                             Elevation, digital elevation, terrain and surface models, topography, slope and landforms
#> 7                                                                               Bathymetry, seafloor and seabed mapping
#> 8            Climate and weather data, reanalyses, climate model output, precipitation, temperature, radiation and wind
#> 9                           Air quality, aerosols, trace gases, greenhouse gases, emissions and atmospheric composition
#> 10           Rivers, streams, discharge, catchments, lakes, reservoirs, groundwater, wetlands, floods and soil moisture
#> 11                                       Snow, glaciers, ice sheets and shelves, sea ice, permafrost and the cryosphere
#> 12                         Oceans, sea surface, sea level, coasts, shorelines, estuaries, tides, waves and ocean colour
#> 13 Hazards and disasters: earthquakes, landslides, wildfires, burned areas, droughts, cyclones, tsunamis and subsidence
#> 14                                          Population grids, settlements, urban areas, buildings and night-time lights
#> 15            Administrative and statistical boundaries, place names, addresses, census geography and cadastral parcels
#> 16                     Roads, railways, ports, airports, power lines, pipelines, dams, utilities and points of interest
#> 17                                 Poverty, income, economic output, health facilities, accessibility and vulnerability
#> 18                                                Energy potential and facilities, mining, mineral and energy resources
#> 19                                    Protected areas, land-use plans and zoning, development plans and land management
#> 20                                                          Mobility, traffic, trajectories and origin-destination data
#> 21                Orthophotos, aerial and satellite images, mosaics, base maps and topographic or historical map sheets
#> 22                                                                 No theme found in the title, keywords or description
gd_vocabulary("data_types")
#>         field                          value
#> 1  data_types              satellite product
#> 2  data_types          aerial or UAV imagery
#> 3  data_types           lidar or point cloud
#> 4  data_types                elevation model
#> 5  data_types                   gridded data
#> 6  data_types                   model output
#> 7  data_types                   vector layer
#> 8  data_types                web map service
#> 9  data_types station or observation network
#> 10 data_types                            map
#>                                                                            definition
#> 1                        Satellite imagery or products derived from satellite sensors
#> 2    Images from aircraft or uncrewed aerial vehicles, orthophotos and photogrammetry
#> 3               Airborne, terrestrial or mobile laser scanning and other point clouds
#> 4                         Digital elevation, terrain, surface or canopy height models
#> 5              Raster or gridded data (GeoTIFF, netCDF, grids at a stated resolution)
#> 6           Output of climate, Earth-system or other simulation models and reanalyses
#> 7      Vector GIS layers (shapefile, GeoJSON, GeoPackage, GML, KML, feature services)
#> 8                                                 OGC or ArcGIS map and tile services
#> 9  Measurements from stations, gauges, buoys, moorings, towers or monitoring networks
#> 10                                                       Maps, atlases and map sheets
```
