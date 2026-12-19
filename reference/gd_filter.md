# Filter catalogue entries

Narrows a catalogue, or the results of
[`gd_search()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_search.md),
by theme, data type, platform, place, bounding box, spatial resolution,
time, source, licence and access. Arguments left `NULL` are not used;
values within one argument are alternatives (any of them), different
arguments must all hold.
[`gd_vocabulary()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_vocabulary.md)
lists the values of each classified column.

## Usage

``` r
gd_filter(
  x,
  theme = NULL,
  type = NULL,
  kind = NULL,
  platform = NULL,
  region = NULL,
  extent = NULL,
  bbox = NULL,
  bbox_mode = c("intersects", "within", "contains"),
  point = NULL,
  resolution = NULL,
  years = NULL,
  period = NULL,
  source_type = NULL,
  source = NULL,
  host = NULL,
  licence = NULL,
  open_licence = FALSE,
  access = NULL,
  record_class = NULL,
  core = FALSE,
  has_doi = NULL,
  biodiversity = NULL,
  text = NULL,
  exclude = NULL
)
```

## Arguments

- x:

  A data frame from
  [`gd_search()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_search.md),
  `gd_filter()` or
  [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).

- theme:

  Themes, such as `"terrain and elevation"`.

- type:

  Data types, such as `"satellite product"` or `"lidar or point cloud"`.

- kind:

  Data kinds: `"layer or product"`, `"observation network"` or
  `"site or campaign data"`.

- platform:

  Platforms or sensors, such as `"Sentinel-2"` or `"UAV"`.

- region:

  Continents, or `"oceans"` for entries that cover only seas.

- extent:

  Extent classes: `"global"`, `"multi-continent"`, `"regional"` or
  `"not stated"`.

- bbox:

  A bounding box `c(west, south, east, north)` in decimal degrees.

- bbox_mode:

  How entries relate to `bbox`: `"intersects"` (default), `"within"`
  (entries inside the box) or `"contains"` (entries that cover the whole
  box, such as global or regional layers for a study area).

- point:

  A location `c(longitude, latitude)`: entries whose bounding box
  contains it.

- resolution:

  Range of spatial resolution in metres, `c(finest, coarsest)`; entries
  without a stated resolution are left out.

- years:

  Range of publication years, `c(first, last)`.

- period:

  Range of years that the data should cover, `c(first, last)`: entries
  whose time coverage overlaps it.

- source_type:

  Source types: `"repository"`, `"agency catalogue"`,
  `"cloud platform"`, `"data portal"`, `"specialist archive"`,
  `"data paper"` or `"reference resource"`.

- source:

  Harvested sources, such as `"datacite"`, `"cmr"`, `"earth_engine"` or
  `"data_europa_eu"` (any of the sources that list an entry).

- host:

  Regular expression matched against the host, publisher and the other
  hosts listing the entry (for example `"Zenodo|PANGAEA"`).

- licence:

  Licence classes, such as `"CC BY (any)"`.

- open_licence:

  Logical. Keep only entries under CC0, public-domain, CC BY or other
  open licences.

- access:

  Access routes, such as `"open download"` or `"cloud platform"`.

- record_class:

  Record classes: `"dataset"`, `"series"`, `"supplement"` or
  `"reference resource"`.

- core:

  Logical. Keep only the core set (datasets and series that are layers,
  products or observation networks).

- has_doi:

  `NULL`, `TRUE` (entries with a DOI) or `FALSE` (without).

- biodiversity:

  `NULL`, `TRUE` (entries also listed in the biodiversity catalogue) or
  `FALSE` (entries not listed there).

- text, exclude:

  Regular expressions that the title, keywords or description must, or
  must not, match.

## Value

The entries that pass every filter, in their original order.

## Details

Bounding boxes are compared on the sphere's longitude circle: boxes that
cross the antimeridian (west greater than east) and longitudes given
from 0 to 360 are handled. Entries without a bounding box are left out
by `bbox` and `point`; use `region` or `extent` to keep them.

## Examples

``` r
cat <- gd_catalogue()
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
# gridded climate data at 1 km or finer
gd_filter(cat, theme = "climate and weather", type = "gridded data", resolution = c(0, 1000))
#>      entry_id
#> 1  GDC0047694
#> 2  GDC0054678
#> 3  GDC0054951
#> 4  GDC0055212
#> 5  GDC0055353
#> 6  GDC0055905
#> 7  GDC0056326
#> 8  GDC0056347
#> 9  GDC0056418
#> 10 GDC0056810
#> 11 GDC0056901
#> 12 GDC0057120
#> 13 GDC0070951
#> 14 GDC0079884
#> 15 GDC0111146
#> 16 GDC0122563
#> 17 GDC0212429
#> 18 GDC0212442
#> 19 GDC0212784
#> 20 GDC0224210
#> 21 GDC0259198
#> 22 GDC0259539
#> 23 GDC0259812
#> 24 GDC0260730
#> 25 GDC0261748
#> 26 GDC0261761
#> 27 GDC0261844
#> 28 GDC0261845
#> 29 GDC0261890
#> 30 GDC0261948
#> 31 GDC0261951
#> 32 GDC0262477
#> 33 GDC0262479
#> 34 GDC0262606
#> 35 GDC0262658
#> 36 GDC0263902
#> 37 GDC0263919
#>                                                                                                                                                                              title
#> 1                                         Supplementary data to Walther et al. (2021), A view from space on global flux towers by MODIS and Landsat: The FluxnetEO dataset (MODIS)
#> 2                                                                                                      MOHC UKESM1.0-LL model output prepared for CMIP6 C4MIP esm-1pct-brch-750PgC
#> 3                                                                                                     MIROC MIROC-ES2H-NB model output prepared for CMIP6 AerChemMIP histSST-piN2O
#> 4                                                                                          EC-Earth-Consortium EC-Earth3 model output prepared for CMIP6 DAMIP ssp245-cov-modgreen
#> 5                                                                                                                       E3SM-Project E3SM2.0 model output prepared for CMIP6 RFMIP
#> 6                                                                                                   CNRM-CERFACS CNRM-ESM2-1 model output prepared for CMIP6 AerChemMIP piClim-SO2
#> 7                                                                                                                MIROC MIROC6 model output prepared for CMIP6 RFMIP piClim-histaer
#> 8                                                                                                              MIROC MIROC-ES2L model output prepared for CMIP6 ScenarioMIP ssp370
#> 9                                                                                                 MOHC HadGEM3-GC31-MM model output prepared for CMIP6 DCPP dcppC-hindcast-noAgung
#> 10                                                                                                             NCC NorESM2-LM model output prepared for CMIP6 LUMIP deforest-globe
#> 11                                                                                                           NOAA-GFDL GFDL-ESM4 model output prepared for CMIP6 C4MIP 1pctCO2-bgc
#> 12                                                                                                                          AS-RCEC TaiESM1.0 model output prepared for CMIP6 CMIP
#> 13                                                                                            Airborne Compact Raman Lidar (CRL) Water Vapor and Temperature Profiles. Version 2.0
#> 14                                                                                                      ABoVE: Landsat Vegetation Greenness Trends, Boreal Forest Biome, 1985-2019
#> 15 Pre-computed mean January maximum and minimum temperature rasters from PRISM 1981-2010 from the conterminous United States, for the StreamStats Fire-Hydrology application 2021
#> 16                  The Adult Adansonia digitata L. (baobab tree) distribution map derived from very high resolution satelite imagery for 2010s across the Sahel at 1km resolution
#> 17                                                                                                                                     GeoBasis Zackenberg - Soil properties - […]
#> 18                                                                                                                      NASA-GISS […] model output prepared for […] AerChemMIP […]
#> 19                                                                                            Estimated sea surface temperature at […] km spatial resolution - Mondrian forest […]
#> 20                                                                                                                               10 m firn temperature data: LGB traverses 1990-95
#> 21                                                                                    LST Night: Malaria Atlas Project Gap-Filled Nighttime Land Surface Temperature (8-Daily 1km)
#> 22                                                                                                                                Sentinel-3 SLSTR Water Surface Temperature (NRT)
#> 23                                                                                                  Digital Earth Africa Normalised Difference Vegetation Index (NDVI) Climatology
#> 24                                                                                                                                          CLIMTAG Precipitation Annual Indicator
#> 25                                                                                              MOD21A1D.061 Terra Land Surface Temperature and 3-Band Emissivity Daily Global 1km
#> 26                                                                                                       MYD11A2.061 Aqua Land Surface Temperature and Emissivity 8-Day Global 1km
#> 27                                                                                                             VNP21A1D.002: Day Land Surface Temperature and Emissivity Daily 1km
#> 28                                                                                                           VNP21A1N.002: Night Land Surface Temperature and Emissivity Daily 1km
#> 29                                                                                                      VNP46A1: VIIRS Daily Gridded Day Night Band 500m Linear Lat Lon Grid Night
#> 30                                                                                                     OpenLandMap Long-term Land Surface Temperature Monthly Day-Night Difference
#> 31                                                                                                                                               OpenLandMap Precipitation Monthly
#> 32                                                                                                                           Mean daily temperature high in July, period 1981-2010
#> 33                                                                                                         Mean daily temperature high in July, period 2070-2099, Scenario RCP 4.5
#> 34                                                   Wind Atlas of Switzerland: Annual average of the modelled wind speed and direction at a height of 150 metres above the ground
#> 35                                                                                                                                Numerical weather analysis KENDA-CH1 - Grid data
#> 36                                                                                      Gridded daily weather data for North America with comprehensive uncertainty quantification
#> 37                                                                               HiMIC-Monthly: A 1 km high-resolution atmospheric moisture index collection over China, 2003–2020
#>                                                                                                                          link
#> 1                                                                                          https://doi.org/10.18160/xtv7-wxvz
#> 2                                                                                   https://doi.org/10.22033/esgf/cmip6.10793
#> 3                                                                                   https://doi.org/10.22033/esgf/cmip6.13382
#> 4                                                                                   https://doi.org/10.22033/esgf/cmip6.14941
#> 5                                                                                   https://doi.org/10.22033/esgf/cmip6.16942
#> 6                                                                                    https://doi.org/10.22033/esgf/cmip6.4146
#> 7                                                                                    https://doi.org/10.22033/esgf/cmip6.5700
#> 8                                                                                    https://doi.org/10.22033/esgf/cmip6.5751
#> 9                                                                                    https://doi.org/10.22033/esgf/cmip6.5910
#> 10                                                                                   https://doi.org/10.22033/esgf/cmip6.7921
#> 11                                                                                   https://doi.org/10.22033/esgf/cmip6.8475
#> 12                                                                                   https://doi.org/10.22033/esgf/cmip6.9684
#> 13                                                                                    https://doi.org/10.26023/jynh-kcze-910f
#> 14                                                                                      https://doi.org/10.3334/ornldaac/2023
#> 15                                                                                            https://doi.org/10.5066/p95kllz
#> 16                                                                                    https://doi.org/10.5281/zenodo.10934202
#> 17                                                                                         https://doi.org/10.17897/spd8-2m73
#> 18                                                                                  https://doi.org/10.22033/esgf/cmip6.18079
#> 19                                                                                    https://doi.org/10.5281/zenodo.19328910
#> 20                                                    https://cmr.earthdata.nasa.gov/search/concepts/C1214313574-AU_AADC.html
#> 21 https://developers.google.com/earth-engine/datasets/catalog/projects_malariaatlasproject_assets_LST_Night_v061_1km_8-Daily
#> 22                                                https://stac.dataspace.copernicus.eu/v1/collections/sentinel-3-sl-2-wst-nrt
#> 23                                                                https://registry.opendata.aws/deafrica-ndvi_climatology_ls/
#> 24                                                                                         https://doi.org/10.71570/754x-n342
#> 25                                                         https://earthengine.openeo.org/v1.0/collections/MODIS/061/MOD21A1D
#> 26                                                          https://earthengine.openeo.org/v1.0/collections/MODIS/061/MYD11A2
#> 27                                                    https://earthengine.openeo.org/v1.0/collections/NASA/VIIRS/002/VNP21A1D
#> 28                                                    https://earthengine.openeo.org/v1.0/collections/NASA/VIIRS/002/VNP21A1N
#> 29                                                     https://earthengine.openeo.org/v1.0/collections/NOAA/VIIRS/001/VNP46A1
#> 30                             https://earthengine.openeo.org/v1.0/collections/OpenLandMap/CLM/CLM_LST_MOD11A2-DAYNIGHT_M/v01
#> 31                            https://earthengine.openeo.org/v1.0/collections/OpenLandMap/CLM/CLM_PRECIPITATION_SM2RAIN_M/v01
#> 32                               https://data.geo.admin.ch/api/stac/v1/collections/ch.bafu.wald-lufttemperatur_juli_1981_2010
#> 33                            https://data.geo.admin.ch/api/stac/v1/collections/ch.bafu.wald-lufttemperatur_juli_2085_maessig
#> 34                                  https://data.geo.admin.ch/api/stac/v1/collections/ch.bfe.windenergie-geschwindigkeit_h150
#> 35                                   https://data.geo.admin.ch/api/stac/v1/collections/ch.meteoschweiz.ogd-analysis-kenda-ch1
#> 36                                                                                     https://doi.org/10.5281/zenodo.4737573
#> 37                                                                                     https://doi.org/10.5281/zenodo.8352539
#>                          doi                                     member_dois
#> 1         10.18160/xtv7-wxvz                              10.18160/xtv7-wxvz
#> 2  10.22033/esgf/cmip6.10793                       10.22033/esgf/cmip6.10793
#> 3  10.22033/esgf/cmip6.13382                       10.22033/esgf/cmip6.13382
#> 4  10.22033/esgf/cmip6.14941                       10.22033/esgf/cmip6.14941
#> 5  10.22033/esgf/cmip6.16942                       10.22033/esgf/cmip6.16942
#> 6   10.22033/esgf/cmip6.4146                        10.22033/esgf/cmip6.4146
#> 7   10.22033/esgf/cmip6.5700                        10.22033/esgf/cmip6.5700
#> 8   10.22033/esgf/cmip6.5751                        10.22033/esgf/cmip6.5751
#> 9   10.22033/esgf/cmip6.5910                        10.22033/esgf/cmip6.5910
#> 10  10.22033/esgf/cmip6.7921                        10.22033/esgf/cmip6.7921
#> 11  10.22033/esgf/cmip6.8475                        10.22033/esgf/cmip6.8475
#> 12  10.22033/esgf/cmip6.9684                        10.22033/esgf/cmip6.9684
#> 13   10.26023/jynh-kcze-910f                         10.26023/jynh-kcze-910f
#> 14     10.3334/ornldaac/2023                           10.3334/ornldaac/2023
#> 15           10.5066/p95kllz                                 10.5066/p95kllz
#> 16   10.5281/zenodo.10934202 10.5281/zenodo.10934202;10.5281/zenodo.10934203
#> 17                                                                          
#> 18                                                                          
#> 19                                                                          
#> 20                                                                          
#> 21                                                                          
#> 22                                                                          
#> 23                                                                          
#> 24        10.71570/754x-n342                              10.71570/754x-n342
#> 25                                                                          
#> 26                                                                          
#> 27                                                                          
#> 28                                                                          
#> 29                                                                          
#> 30                                                                          
#> 31                                                                          
#> 32                                                                          
#> 33                                                                          
#> 34                                                                          
#> 35                                                                          
#> 36    10.5281/zenodo.4737573                          10.5281/zenodo.4737573
#> 37    10.5281/zenodo.8352539                          10.5281/zenodo.8352539
#>    n_records record_class      source_type                 sources
#> 1          1   supplement       repository                datacite
#> 2          1      dataset       repository                datacite
#> 3          1      dataset       repository                datacite
#> 4          1      dataset       repository                datacite
#> 5          1      dataset       repository                datacite
#> 6          1      dataset       repository                datacite
#> 7          1      dataset       repository                datacite
#> 8          1      dataset       repository                datacite
#> 9          1      dataset       repository                datacite
#> 10         1      dataset       repository                datacite
#> 11         1      dataset       repository                datacite
#> 12         1      dataset       repository                datacite
#> 13         1      dataset       repository                datacite
#> 14         2      dataset       repository            datacite;cmr
#> 15         1      dataset       repository                datacite
#> 16         2      dataset       repository                datacite
#> 17        68       series       repository                datacite
#> 18        27       series       repository                datacite
#> 19        74       series       repository                datacite
#> 20         1      dataset agency catalogue                     cmr
#> 21         2      dataset   cloud platform earth_engine;stac_index
#> 22         1      dataset   cloud platform    copernicus_dataspace
#> 23         1      dataset   cloud platform           aws_open_data
#> 24         1      dataset   cloud platform              stac_index
#> 25         1      dataset   cloud platform              stac_index
#> 26         1      dataset   cloud platform              stac_index
#> 27         1      dataset   cloud platform              stac_index
#> 28         1      dataset   cloud platform              stac_index
#> 29         1      dataset   cloud platform              stac_index
#> 30         1      dataset   cloud platform              stac_index
#> 31         1      dataset   cloud platform              stac_index
#> 32         1      dataset   cloud platform              stac_index
#> 33         1      dataset   cloud platform              stac_index
#> 34         1      dataset   cloud platform              stac_index
#> 35         1      dataset   cloud platform              stac_index
#> 36         1      dataset       data paper           scidata_miner
#> 37         1      dataset       data paper           scidata_miner
#>                                   host                  also_listed_in
#> 1            ICOS ERIC - Carbon Portal                                
#> 2  Earth System Grid Federation (DKRZ)                                
#> 3  Earth System Grid Federation (DKRZ)                                
#> 4  Earth System Grid Federation (DKRZ)                                
#> 5  Earth System Grid Federation (DKRZ)                                
#> 6  Earth System Grid Federation (DKRZ)                                
#> 7  Earth System Grid Federation (DKRZ)                                
#> 8  Earth System Grid Federation (DKRZ)                                
#> 9  Earth System Grid Federation (DKRZ)                                
#> 10 Earth System Grid Federation (DKRZ)                                
#> 11 Earth System Grid Federation (DKRZ)                                
#> 12 Earth System Grid Federation (DKRZ)                                
#> 13     NCAR Earth Observing Laboratory                                
#> 14                           ORNL DAAC NASA Common Metadata Repository
#> 15                    USGS ScienceBase                                
#> 16                              Zenodo                                
#> 17      Greenland Ecosystem Monitoring                                
#> 18 Earth System Grid Federation (DKRZ)                                
#> 19                              Zenodo                                
#> 20     NASA Common Metadata Repository                                
#> 21                 Google Earth Engine    Google Earth Engine (openEO)
#> 22     Copernicus Data Space Ecosystem                                
#> 23        Registry of Open Data on AWS                                
#> 24                          Terrascope                                
#> 25        Google Earth Engine (openEO)                                
#> 26        Google Earth Engine (openEO)                                
#> 27        Google Earth Engine (openEO)                                
#> 28        Google Earth Engine (openEO)                                
#> 29        Google Earth Engine (openEO)                                
#> 30        Google Earth Engine (openEO)                                
#> 31        Google Earth Engine (openEO)                                
#> 32                   data.geo.admin.ch                                
#> 33                   data.geo.admin.ch                                
#> 34                   data.geo.admin.ch                                
#> 35                   data.geo.admin.ch                                
#> 36                     Scientific Data                                
#> 37                     Scientific Data                                
#>                                                   publisher
#> 1                                 ICOS ERIC - Carbon Portal
#> 2                              Earth System Grid Federation
#> 3                              Earth System Grid Federation
#> 4                              Earth System Grid Federation
#> 5                              Earth System Grid Federation
#> 6                              Earth System Grid Federation
#> 7                              Earth System Grid Federation
#> 8                              Earth System Grid Federation
#> 9                              Earth System Grid Federation
#> 10                             Earth System Grid Federation
#> 11                             Earth System Grid Federation
#> 12                             Earth System Grid Federation
#> 13                      NSF NCAR Earth Observing Laboratory
#> 14                   ORNL Distributed Active Archive Center
#> 15                                   U.S. Geological Survey
#> 16                                                   Zenodo
#> 17                           Greenland Ecosystem Monitoring
#> 18                             Earth System Grid Federation
#> 19                                                   Zenodo
#> 20                                                  AU/AADC
#> 21                                The Malaria Atlas Project
#> 22                                                 EUMETSAT
#> 23                                     Digital Earth Africa
#> 24                                                     VITO
#> 25                             Google Earth Engine (openEO)
#> 26                             Google Earth Engine (openEO)
#> 27                             Google Earth Engine (openEO)
#> 28                             Google Earth Engine (openEO)
#> 29                             Google Earth Engine (openEO)
#> 30                             Google Earth Engine (openEO)
#> 31                             Google Earth Engine (openEO)
#> 32                  Federal Office for the Environment FOEN
#> 33                  Federal Office for the Environment FOEN
#> 34                    Swiss Federal Office of Energy - SFOE
#> 35 Federal Office of Meteorology and Climatology MeteoSwiss
#> 36                                          Scientific Data
#> 37                                          Scientific Data
#>                             client year
#> 1                         snd.icos 2021
#> 2                        dkrz.esgf 2019
#> 3                        dkrz.esgf 2020
#> 4                        dkrz.esgf 2020
#> 5                        dkrz.esgf 2022
#> 6                        dkrz.esgf 2019
#> 7                        dkrz.esgf 2019
#> 8                        dkrz.esgf 2019
#> 9                        dkrz.esgf 2020
#> 10                       dkrz.esgf 2020
#> 11                       dkrz.esgf 2018
#> 12                       dkrz.esgf 2019
#> 13                        ucar.eol 2020
#> 14                      esdis.ornl 2022
#> 15                       usgs.prod 2021
#> 16                     cern.zenodo 2024
#> 17                          dk.gem 2020
#> 18                       dkrz.esgf 2020
#> 19                     cern.zenodo 2026
#> 20                         AU_AADC   NA
#> 21             Google Earth Engine   NA
#> 22 Copernicus Data Space Ecosystem   NA
#> 23    Registry of Open Data on AWS   NA
#> 24                      Terrascope   NA
#> 25    Google Earth Engine (openEO)   NA
#> 26    Google Earth Engine (openEO)   NA
#> 27    Google Earth Engine (openEO)   NA
#> 28    Google Earth Engine (openEO)   NA
#> 29    Google Earth Engine (openEO)   NA
#> 30    Google Earth Engine (openEO)   NA
#> 31    Google Earth Engine (openEO)   NA
#> 32               data.geo.admin.ch   NA
#> 33               data.geo.admin.ch   NA
#> 34               data.geo.admin.ch   NA
#> 35               data.geo.admin.ch   NA
#> 36                 Scientific Data 2021
#> 37                 Scientific Data 2024
#>                                                                                                                                                                                creators
#> 1                                                                                                                                                                                      
#> 2                                                                                                                                                                          Jones, Chris
#> 3                                                                                                       Sudo, Kengo; Takemura, Toshihiko; Abe, Manabu; Arakawa, Osamu; Watanabe, Shingo
#> 4                                                                                                                                                        EC-Earth Consortium (EC-Earth)
#> 5                                                                                                                          Bader, David C.; Leung, Ruby; Taylor, Mark; McCoy, Renata B.
#> 6                                                                                                                                                                      Seferian, Roland
#> 7                                                                                                                                                      Sekiguchi, Miho; Shiogama, Hideo
#> 8                                                                                                 Tachiiri, Kaoru; Abe, Manabu; Hajima, Tomohiro; Arakawa, Osamu; Suzuki, Tatsuo et al.
#> 9                                                                                                                                                                       Hermanson, Leon
#> 10                                                                                                      Cai, Lei; Lee, Hanna; Aas, Kjetil Schanke; Bentsen, Mats; Seland, Øyvind et al.
#> 11                                                                                    Krasting, John P.; Blanton, Chris; McHugh, Colleen; Radhakrishnan, Aparna; John, Jasmin G. et al.
#> 12                                                                                                                                                    Lee, Wei-Liang; Liang, Hsin-Chien
#> 13                                                                                                                                                                             Wang, Z.
#> 14                                                                                                                                                            Berner, L.T.; Goetz, S.J.
#> 15                                                                                                                                                   Schultz, August R; Kolb, Katharine
#> 16                                                                                                           Huang, Ke; Brandt, Martin; Fensholt, Rasmus; University of Copenhagen, IGN
#> 17                                                                                                                                                       Greenland Ecosystem Monitoring
#> 18                                                                                                                                 NASA Goddard Institute For Space Studies (NASA/GISS)
#> 19                                                                               Serpico, Bruno Sebastiano; Moser, Gabriele; Basit, Abdul; Castellano, Michela; Massa, Francesco et al.
#> 20                                                                                                                                                                                     
#> 21                                                                                                                                                                                     
#> 22                                                                                                                                                                                     
#> 23                                                                                                                                                                                     
#> 24                                                                                                                                                                                     
#> 25                                                                                                                                                                                     
#> 26                                                                                                                                                                                     
#> 27                                                                                                                                                                                     
#> 28                                                                                                                                                                                     
#> 29                                                                                                                                                                                     
#> 30                                                                                                                                                                                     
#> 31                                                                                                                                                                                     
#> 32                                                                                                                                                                                     
#> 33                                                                                                                                                                                     
#> 34                                                                                                                                                                                     
#> 35                                                                                                                                                                                     
#> 36 [""Peter Thornton"", ""R. Shrestha"", ""Michele Thornton"", ""Shih‐Chieh Kao"", ""Yaxing Wei"", ""Bruce E. Wilson"", ""Peter E. Thornton"", ""Rupesh Shrestha"", ""Shih-Chieh Kao""]
#> 37                                                  [""Hui Zhang"", ""Ming Luo"", ""Wenfeng Zhan"", ""Yongquan Zhao"", ""Yuanjian Yang"", ""Erjia Ge"", ""Guicai Ning"", ""Jing Cong""]
#>                                                                                                                                                                                                                                                                                                                                                                                                            keywords
#> 1                                                                                                                                                                                                                                                                                                                    MODIS; surface reflectance; land surface temperature; eddy-covariance stations; remote sensing
#> 2                                                                                                                                                                                                                                                                                                                                                 CMIP6; climate; CMIP6.C4MIP.MOHC.UKESM1-0-LL.esm-1pct-brch-750PgC
#> 3                                                                                                                                                                                                                                                                                                                                                CMIP6; climate; CMIP6.AerChemMIP.MIROC.MIROC-ES2H-NB.histSST-piN2O
#> 4                                                                                                                                                                                                                                                                                                                                     CMIP6; climate; CMIP6.DAMIP.EC-Earth-Consortium.EC-Earth3.ssp245-cov-modgreen
#> 5                                                                                                                                                                                                                                                                                                                                                                 CMIP6; climate; CMIP6.RFMIP.E3SM-Project.E3SM-2-0
#> 6                                                                                                                                                                                                                                                                                                                                              CMIP6; climate; CMIP6.AerChemMIP.CNRM-CERFACS.CNRM-ESM2-1.piClim-SO2
#> 7                                                                                                                                                                                                                                                                                                                                                           CMIP6; climate; CMIP6.RFMIP.MIROC.MIROC6.piClim-histaer
#> 8                                                                                                                                                                                                                                                                                                                                                         CMIP6; climate; CMIP6.ScenarioMIP.MIROC.MIROC-ES2L.ssp370
#> 9                                                                                                                                                                                                                                                                                                                                            CMIP6; climate; CMIP6.DCPP.MOHC.HadGEM3-GC31-MM.dcppC-hindcast-noAgung
#> 10                                                                                                                                                                                                                                                                                                                                                        CMIP6; climate; CMIP6.LUMIP.NCC.NorESM2-LM.deforest-globe
#> 11                                                                                                                                                                                                                                                                                                                                                      CMIP6; climate; CMIP6.C4MIP.NOAA-GFDL.GFDL-ESM4.1pctCO2-bgc
#> 12                                                                                                                                                                                                                                                                                                                                                                       CMIP6; climate; CMIP6.CMIP.AS-RCEC.TaiESM1
#> 13                                  Upper Air; Aircraft; University of Wyoming King Air; Aircraft > > UWKA > University of Wyoming King Air > 64b518f5-2026-4c5b-9bae-9fa55b5b5778; CRL - Compact Raman Lidar; Raman Lidar; Earth Remote Sensing Instruments > Active Remote Sensing > Profilers/Sounders > Lidar/Laser Sounders > RL > Raman Lidar > 3cc266de-68cd-42bf-88e6-a508869901a6; EARTH SCIENCE > ATMOSPH
#> 14 BIOSPHERE, ECOSYSTEMS, TERRESTRIAL ECOSYSTEMS, FORESTS; CLIMATE INDICATORS, BIOSPHERIC INDICATORS, PHENOLOGICAL CHANGES, PLANT PHENOLOGICAL CHANGES; BIOSPHERE, VEGETATION, VEGETATION INDEX, NORMALIZED DIFFERENCE VEGETATION INDEX (NDVI); BIOSPHERE, VEGETATION, PLANT PHENOLOGY,; BIOSPHERE, VEGETATION, EVERGREEN VEGETATION,; LAND SURFACE, LAND USE/LAND COVER, LAND USE/LAND COVER CLASSIFICATION, VEGET
#> 15                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 16                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 17                                                                                                                                                                                                                                                                                                           ARCTIC; CLIMATE INDICATORS; ECOSYSTEMS; GREENLAND; GEOGRAPHY; PHYSICAL GEOGRAPHY; ARCTIC TUNDRA; SOILS
#> 18                                                                                                                                                                                                                                                                                                                                            CMIP6; climate; CMIP6.AerChemMIP.NASA-GISS.GISS-E2-1-H.ssp370-lowNTCF
#> 19                               Copernicus Programme; Earth Science > Oceans > Ocean Temperature > Water Temperature (46206E8C-8Def-406F-9E62-Da4E74633A58); Earth Science Services > Models > Machine Learning Models (fe4392b0-13a9-43ff-bacc-f44a65aed4fa); Earth Science Services > Models > Machine Learning Models > Ensemble Models > Random Forest (A68048F4-181C-4C6C-9Bfa-9E4171E9F237); Instruments > E
#> 20                                                                                                                                                                                                                                                                                                                                                                                                    FIELD SURVEYS
#> 21                                                                                                                                                                                                                                                                                                                                                               lst; map; surface-temperature; weather-and-climate
#> 22                                                                                                                                                                                                                                                                                            1000m; Aerosol; Copernicus; EC; ESA; EU; EUMETSAT; Global; PT3H; SLSTR; SL_2_WST____; Satellite; Sentinel; Sentinel-3
#> 23                                                                                                                                                                                                                                                                                 aws-pds; agriculture; disaster response; earth observation; geospatial; natural resource; satellite imagery; deafrica; stac; cog
#> 24                                                                                                                                                                                                                                                                                                                                                             climtag; climate; agriculture; precipitation; annual
#> 25                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 26                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 27                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 28                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 29                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 30                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 31                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 32                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 33                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 34                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 35                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 36                                                                                                                                                                                                                                                                                                                                   Climatology; Environmental science; Geography; Meteorology; Geology; query:gis
#> 37                                                                                                                                                                                                                                             Environmental science; Land cover; Water content; Moisture; Climatology; Atmospheric sciences; Scale (ratio); Meteorology; Geography; Land use; Cartography; Geology
#>                                                                                           themes
#> 1                                                                            climate and weather
#> 2                                                                            climate and weather
#> 3                                                                            climate and weather
#> 4                                                                            climate and weather
#> 5                                                                            climate and weather
#> 6                                                                            climate and weather
#> 7                                                                            climate and weather
#> 8                                                                            climate and weather
#> 9                                                                            climate and weather
#> 10                                                                           climate and weather
#> 11                                                                           climate and weather
#> 12                                                                           climate and weather
#> 13     climate and weather;atmosphere and air quality;boundaries and places;energy and resources
#> 14                            land cover and land use;vegetation and forests;climate and weather
#> 15                                       climate and weather;water and hydrology;natural hazards
#> 16                              climate and weather;imagery and base maps;vegetation and forests
#> 17                                                                      climate and weather;soil
#> 18                                                                           climate and weather
#> 19                                  climate and weather;oceans and coasts;vegetation and forests
#> 20                                                  climate and weather;snow, ice and permafrost
#> 21                                                 climate and weather;socio-economic and health
#> 22                                                climate and weather;atmosphere and air quality
#> 23  vegetation and forests;agriculture;climate and weather;natural hazards;imagery and base maps
#> 24                                                               agriculture;climate and weather
#> 25                                                                           climate and weather
#> 26                                                                           climate and weather
#> 27                                                                           climate and weather
#> 28                                                                           climate and weather
#> 29                     climate and weather;atmosphere and air quality;population and settlements
#> 30                                                                           climate and weather
#> 31                                                                           climate and weather
#> 32                                                                           climate and weather
#> 33                                                                           climate and weather
#> 34                                                                           climate and weather
#> 35                                                                           climate and weather
#> 36                                                    geology and geophysics;climate and weather
#> 37 land cover and land use;geology and geophysics;climate and weather;atmosphere and air quality
#>          theme_basis
#> 1  title or keywords
#> 2  title or keywords
#> 3  title or keywords
#> 4  title or keywords
#> 5  title or keywords
#> 6  title or keywords
#> 7  title or keywords
#> 8  title or keywords
#> 9  title or keywords
#> 10 title or keywords
#> 11 title or keywords
#> 12 title or keywords
#> 13 title or keywords
#> 14 title or keywords
#> 15 title or keywords
#> 16       description
#> 17 title or keywords
#> 18 title or keywords
#> 19 title or keywords
#> 20 title or keywords
#> 21 title or keywords
#> 22 title or keywords
#> 23 title or keywords
#> 24 title or keywords
#> 25 title or keywords
#> 26 title or keywords
#> 27 title or keywords
#> 28 title or keywords
#> 29       description
#> 30 title or keywords
#> 31 title or keywords
#> 32 title or keywords
#> 33 title or keywords
#> 34 title or keywords
#> 35 title or keywords
#> 36 title or keywords
#> 37 title or keywords
#>                                                       data_types
#> 1  gridded data;satellite product;station or observation network
#> 2                                      gridded data;model output
#> 3                                      gridded data;model output
#> 4                                      gridded data;model output
#> 5                                      gridded data;model output
#> 6                                      gridded data;model output
#> 7                                      gridded data;model output
#> 8                                      gridded data;model output
#> 9                                      gridded data;model output
#> 10                                     gridded data;model output
#> 11                                     gridded data;model output
#> 12                                     gridded data;model output
#> 13           gridded data;lidar or point cloud;satellite product
#> 14                                gridded data;satellite product
#> 15                                                  gridded data
#> 16                                              gridded data;map
#> 17                                                  gridded data
#> 18                                     gridded data;model output
#> 19                                gridded data;satellite product
#> 20                                                  gridded data
#> 21                            gridded data;map;satellite product
#> 22                                gridded data;satellite product
#> 23                                gridded data;satellite product
#> 24                                                  gridded data
#> 25                                gridded data;satellite product
#> 26                                                  gridded data
#> 27                                gridded data;satellite product
#> 28                                gridded data;satellite product
#> 29                                gridded data;satellite product
#> 30                                gridded data;satellite product
#> 31                                gridded data;satellite product
#> 32                                                  gridded data
#> 33                                                  gridded data
#> 34                                              gridded data;map
#> 35                                                  gridded data
#> 36                                              gridded data;map
#> 37                                              gridded data;map
#>                data_kind     platforms resolution_m resolution_class
#> 1       layer or product Landsat;MODIS       500.00       100 m-1 km
#> 2       layer or product                       1.00           1-10 m
#> 3       layer or product                       2.00           1-10 m
#> 4       layer or product                       1.00           1-10 m
#> 5       layer or product                      10.00         10-100 m
#> 6       layer or product                       1.00           1-10 m
#> 7       layer or product                       2.00           1-10 m
#> 8       layer or product                       2.00           1-10 m
#> 9       layer or product                       1.00           1-10 m
#> 10      layer or product                       2.50           1-10 m
#> 11      layer or product                       2.00           1-10 m
#> 12      layer or product                      10.00         10-100 m
#> 13      layer or product                     100.00       100 m-1 km
#> 14      layer or product       Landsat       300.00       100 m-1 km
#> 15      layer or product                      30.00         10-100 m
#> 16      layer or product                    1000.00          1-10 km
#> 17 site or campaign data                       0.85             <1 m
#> 18      layer or product                      10.00         10-100 m
#> 19      layer or product    Sentinel-3      1000.00          1-10 km
#> 20      layer or product                      10.00         10-100 m
#> 21      layer or product         MODIS      1000.00          1-10 km
#> 22      layer or product    Sentinel-3      1000.00          1-10 km
#> 23      layer or product       Landsat        30.00         10-100 m
#> 24      layer or product                     926.10       100 m-1 km
#> 25      layer or product         MODIS      1000.00          1-10 km
#> 26      layer or product                    1000.00          1-10 km
#> 27      layer or product   MODIS;VIIRS      1000.00          1-10 km
#> 28      layer or product   MODIS;VIIRS      1000.00          1-10 km
#> 29      layer or product         VIIRS       500.00       100 m-1 km
#> 30      layer or product         MODIS      1000.00          1-10 km
#> 31      layer or product   GPM or TRMM      1000.00          1-10 km
#> 32      layer or product                      25.00         10-100 m
#> 33      layer or product                      25.00         10-100 m
#> 34      layer or product                       1.30           1-10 m
#> 35      layer or product                    1000.00          1-10 km
#> 36      layer or product                    1000.00          1-10 km
#> 37      layer or product                    1000.00          1-10 km
#>    period_start period_end          extent
#> 1          2021       2021          global
#> 2            NA         NA      not stated
#> 3            NA         NA      not stated
#> 4            NA         NA      not stated
#> 5            NA         NA      not stated
#> 6            NA         NA      not stated
#> 7            NA         NA      not stated
#> 8            NA         NA      not stated
#> 9            NA         NA      not stated
#> 10           NA         NA      not stated
#> 11           NA         NA      not stated
#> 12           NA         NA      not stated
#> 13           NA         NA        regional
#> 14         1985       2019 multi-continent
#> 15         1981       2010        regional
#> 16         2010       2010        regional
#> 17           NA         NA        regional
#> 18           NA         NA      not stated
#> 19           NA         NA      not stated
#> 20         1989       1995        regional
#> 21         2001       2024          global
#> 22         2017       2017          global
#> 23           NA         NA        regional
#> 24         1981       1981 multi-continent
#> 25         2000       2026          global
#> 26         2002       2026          global
#> 27         2012       2026          global
#> 28         2012       2026          global
#> 29         2012       2025          global
#> 30         2000       2018          global
#> 31         2007       2019          global
#> 32         2021       2021        regional
#> 33         2021       2021        regional
#> 34         2018       2018        regional
#> 35         2026       2026        regional
#> 36           NA         NA        regional
#> 37         2003       2020        regional
#>                                                              regions
#> 1  Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 2                                                                   
#> 3                                                                   
#> 4                                                                   
#> 5                                                                   
#> 6                                                                   
#> 7                                                                   
#> 8                                                                   
#> 9                                                                   
#> 10                                                                  
#> 11                                                                  
#> 12                                                                  
#> 13                                                     North America
#> 14                                         Asia;Europe;North America
#> 15                                                     North America
#> 16                                                            Africa
#> 17                                                     North America
#> 18                                                                  
#> 19                                                                  
#> 20                                                        Antarctica
#> 21 Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 22 Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 23                                                            Africa
#> 24                                                     Africa;Europe
#> 25 Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 26 Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 27 Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 28 Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 29 Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 30 Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 31 Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 32                                                            Europe
#> 33                                                            Europe
#> 34                                                            Europe
#> 35                                                            Europe
#> 36                                                     North America
#> 37                                                              Asia
#>    region_basis     west    south     east    north             licence_class
#> 1   place names       NA       NA       NA       NA               CC BY (any)
#> 2                     NA       NA       NA       NA               CC BY (any)
#> 3                     NA       NA       NA       NA               CC BY (any)
#> 4                     NA       NA       NA       NA               CC BY (any)
#> 5                     NA       NA       NA       NA               CC BY (any)
#> 6                     NA       NA       NA       NA               CC BY (any)
#> 7                     NA       NA       NA       NA               CC BY (any)
#> 8                     NA       NA       NA       NA               CC BY (any)
#> 9                     NA       NA       NA       NA               CC BY (any)
#> 10                    NA       NA       NA       NA               CC BY (any)
#> 11                    NA       NA       NA       NA               CC BY (any)
#> 12                    NA       NA       NA       NA               CC BY (any)
#> 13  coordinates  -90.450  45.8000 -89.9000  46.1000 proprietary or restricted
#> 14  coordinates -180.000  45.0000 180.0000  72.0000                not stated
#> 15  place names       NA       NA       NA       NA                not stated
#> 16  place names       NA       NA       NA       NA               CC BY (any)
#> 17  coordinates  -20.666  74.4608 -20.4317  74.5152               CC BY (any)
#> 18                    NA       NA       NA       NA      CC0 or public domain
#> 19                    NA       NA       NA       NA               CC BY (any)
#> 20  coordinates   54.000 -77.0000  78.0000 -69.0000                not stated
#> 21  coordinates -180.000 -90.0000 180.0000  90.0000            CC BY-NC (any)
#> 22  coordinates -180.000 -90.0000 180.0000  90.0000                     other
#> 23  place names       NA       NA       NA       NA               CC BY (any)
#> 24  coordinates   -9.500  36.6500  18.5200  55.0600                     other
#> 25  coordinates -180.000 -90.0000 180.0000  90.0000                     other
#> 26  coordinates -180.000 -90.0000 180.0000  90.0000                     other
#> 27  coordinates -180.000 -90.0000 180.0000  90.0000                     other
#> 28  coordinates -180.000 -90.0000 180.0000  90.0000                     other
#> 29  coordinates -180.000 -90.0000 180.0000  90.0000                     other
#> 30  coordinates -180.000 -90.0000 180.0000  90.0000               CC BY (any)
#> 31  coordinates -180.000 -90.0000 180.0000  90.0000               CC BY (any)
#> 32  coordinates    5.960  45.8200  10.4900  47.8100                     other
#> 33  coordinates    5.960  45.8200  10.4900  47.8100                     other
#> 34  coordinates    5.960  45.8200  10.4900  47.8100                     other
#> 35  coordinates   -0.820  42.0300  17.7100  50.5000               CC BY (any)
#> 36  place names       NA       NA       NA       NA                not stated
#> 37  place names       NA       NA       NA       NA                not stated
#>         access_route
#> 1      open download
#> 2      open download
#> 3      open download
#> 4      open download
#> 5      open download
#> 6      open download
#> 7      open download
#> 8      open download
#> 9      open download
#> 10     open download
#> 11     open download
#> 12     open download
#> 13          see link
#> 14          see link
#> 15          see link
#> 16     open download
#> 17     open download
#> 18     open download
#> 19     open download
#> 20          see link
#> 21    cloud platform
#> 22 free registration
#> 23    cloud platform
#> 24          see link
#> 25          see link
#> 26          see link
#> 27          see link
#> 28          see link
#> 29          see link
#> 30          see link
#> 31          see link
#> 32          see link
#> 33          see link
#> 34          see link
#> 35          see link
#> 36          see link
#> 37          see link
#>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                related_paper_dois
#> 1                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
#> 2                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
#> 3                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
#> 4                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
#> 5                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
#> 6                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
#> 7                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  10.1029/2019ef001461;10.5194/acp-20-11955-2020
#> 8                                                                                                                                                                                                                                                     10.1007/s13351-022-1202-7;10.1017/9781009157896;10.1017/9781009157896.006;10.1017/9781009157896.007;10.1017/9781009157896.010;10.1017/9781009157896.011;10.1017/9781009157896.012;10.1017/9781009157896.013;10.1017/9781009157896.021;10.1029/2021gl092449;10.1289/ehp11068
#> 9                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
#> 10                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 11                                                                                                                                                                                                                                                                                                                                                                                                                                                                                10.1017/9781009157896;10.1017/9781009157896.007
#> 12 10.1017/9781009157896;10.1017/9781009157896.005;10.1017/9781009157896.006;10.1017/9781009157896.010;10.1017/9781009157896.011;10.1017/9781009157896.012;10.1017/9781009157896.013;10.1017/9781009157896.021;10.1029/2021gl092449;10.1029/2022jd037382;10.1029/2024gl109265;10.1038/s41558-020-00957-9;10.1038/s41598-022-26513-3;10.21203/rs.3.rs-1274137/v1;10.21203/rs.3.rs-1903026/v1;10.22541/essoar.167078790.00035564/v1;10.3389/fenvs.2024.1294446;10.5194/esd-12-1061-2021;10.5194/esd-2021-43;10.5194/esd-2021-43-ac1
#> 13                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 14                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 15                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 16                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 17                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 18                                                                                                                                                                                                                                                                                                                                                                             10.1017/9781009157896;10.1017/9781009157896.006;10.1017/9781009157896.008;10.1029/2022jd036452;10.1038/s43247-022-00476-9;10.1088/1748-9326/ac4a34
#> 19                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 20                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 21                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 22                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 23                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 24                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 25                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 26                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 27                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 28                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 29                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 30                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 31                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 32                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 33                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 34                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 35                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 36                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     10.1038/s41597-021-00973-0
#> 37                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     10.1038/s41597-024-03230-2
#>    citations views downloads
#> 1         NA    NA        NA
#> 2         NA    NA        NA
#> 3         NA    NA        NA
#> 4         NA    NA        NA
#> 5         NA    NA        NA
#> 6          1    NA        NA
#> 7          2    NA        NA
#> 8         48    NA        NA
#> 9         NA    NA        NA
#> 10        NA    NA        NA
#> 11         3    NA        NA
#> 12        28    NA        NA
#> 13         1    NA        NA
#> 14        NA    NA        NA
#> 15        NA    NA        NA
#> 16        NA    NA        NA
#> 17        NA    NA        NA
#> 18        40    NA        NA
#> 19        NA    NA        NA
#> 20        NA    NA        NA
#> 21        NA    NA        NA
#> 22        NA    NA        NA
#> 23        NA    NA        NA
#> 24        NA    NA        NA
#> 25        NA    NA        NA
#> 26        NA    NA        NA
#> 27        NA    NA        NA
#> 28        NA    NA        NA
#> 29        NA    NA        NA
#> 30        NA    NA        NA
#> 31        NA    NA        NA
#> 32        NA    NA        NA
#> 33        NA    NA        NA
#> 34        NA    NA        NA
#> 35        NA    NA        NA
#> 36        NA    NA        NA
#> 37        NA    NA        NA
#>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   description
#> 1    Quality checked and gap-filled daily MODIS observations of surface reflectance and land surface temperature at global eddy co-variance sites for the time period 2000-2020. Two product versions: one features all MODIS pixels within 2km radius around a given site, and a second version consists of an average time series that represents the area within 1km2 around a site. All data layers have a complementary layer with gap-fill information. MODIS data comprise all sites in the Fluxnet La Thuile, Berkeley and ICOS Drought 2018 data releases. FluxnetEO MODIS reflectance products: enhanced vegetation
#> 2    Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.C4MIP.MOHC.UKESM1-0-LL.esm-1pct-brch-750PgC' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The UKESM1.0-N96ORCA1 climate model, released in 2018, includes the following components: aerosol: UKCA-GLOMAP-mode, atmos: MetUM-HadGEM3-GA7.1 (N96; 192 x 144 longitude/latitude; 85 levels; top level 85 km), atmosChem: UKCA-StratTrop, land: JULES-ES-1.0, ocean: NEMO
#> 3    Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.AerChemMIP.MIROC.MIROC-ES2H-NB.histSST-piN2O' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The MIROC-ES2H with No BiogenicCycle climate model, released in 2019, includes the following components: aerosol: SPRINTARS6.0, atmos: CCSR AGCM (T85; 256 x 128 longitude/latitude; 81 levels; top level 0.004 hPa), atmosChem: CHASER4.0 (T42; 128 x 64 longitude/latitu
#> 4    Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.DAMIP.EC-Earth-Consortium.EC-Earth3.ssp245-cov-modgreen' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The EC Earth 3.3 climate model, released in 2019, includes the following components: atmos: IFS cy36r4 (TL255, linearly reduced Gaussian grid equivalent to 512 x 256 longitude/latitude; 91 levels; top level 0.01 hPa), land: HTESSEL (land surface scheme bu
#> 5    Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.RFMIP.E3SM-Project.E3SM-2-0' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The E3SM 2.0 (Energy Exascale Earth System Model) climate model, released in 2022, includes the following components: aerosol: MAM4 with new resuspension, marine organics, secondary organics, and dust (atmos grid), atmos: EAM (v2.0, cubed sphere spectral-element grid; 5400 elements,
#> 6    Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.AerChemMIP.CNRM-CERFACS.CNRM-ESM2-1.piClim-SO2' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The CNRM-ESM2-1 climate model, released in 2017, includes the following components: aerosol: TACTIC_v2, atmos: Arpege 6.3 (T127; Gaussian Reduced with 24572 grid points in total distributed over 128 latitude circles (with 256 grid points per latitude circle betwee
#> 7    Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.RFMIP.MIROC.MIROC6.piClim-histaer' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The MIROC6 climate model, released in 2017, includes the following components: aerosol: SPRINTARS6.0, atmos: CCSR AGCM (T85; 256 x 128 longitude/latitude; 81 levels; top level 0.004 hPa), land: MATSIRO6.0, ocean: COCO4.9 (tripolar primarily 1deg; 360 x 256 longitude/latitude; 
#> 8    Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.ScenarioMIP.MIROC.MIROC-ES2L.ssp370' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The MIROC-ES2L climate model, released in 2018, includes the following components: aerosol: SPRINTARS6.0, atmos: CCSR AGCM (T42; 128 x 64 longitude/latitude; 40 levels; top level 3 hPa), land: MATSIRO6.0+VISIT-e ver.1.0, ocean: COCO4.9 (tripolar primarily 1deg; 360 x 256 lon
#> 9    Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.DCPP.MOHC.HadGEM3-GC31-MM.dcppC-hindcast-noAgung' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The HadGEM3-GC3.1-N216ORCA025 climate model, released in 2016, includes the following components: aerosol: UKCA-GLOMAP-mode, atmos: MetUM-HadGEM3-GA7.1 (N216; 432 x 324 longitude/latitude; 85 levels; top level 85 km), land: JULES-HadGEM3-GL7.1, ocean: NEMO-HadGE
#> 10   Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.LUMIP.NCC.NorESM2-LM.deforest-globe' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The NorESM2-LM (low atmosphere-medium ocean resolution, GHG concentration driven) climate model, released in 2017, includes the following components: aerosol: OsloAero, atmos: CAM-OSLO (2 degree resolution; 144 x 96; 32 levels; top level 3 mb), atmosChem: OsloChemSimp, land:
#> 11   Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.C4MIP.NOAA-GFDL.GFDL-ESM4.1pctCO2-bgc' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The GFDL-ESM4 climate model, released in 2018, includes the following components: aerosol: interactive, atmos: GFDL-AM4.1 (Cubed-sphere (c96) - 1 degree nominal horizontal resolution; 360 x 180 longitude/latitude; 49 levels; top level 1 Pa), atmosChem: GFDL-ATMCHEM4.1 (ful
#> 12   Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.CMIP.AS-RCEC.TaiESM1' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The Taiwan Earth System Model 1.0 climate model, released in 2018, includes the following components: aerosol: SNAP (same grid as atmos), atmos: TaiAM1 (0.9x1.25 degree; 288 x 192 longitude/latitude; 30 levels; top level ~2 hPa), atmosChem: SNAP (same grid as atmos), land: CLM4.0 (same gri
#> 13   Compact Raman Lidar (CRL) measurements of water vapor and temperature profiles from the University of Wyoming King Air (UWKA) aircraft during the Chequamegon Heterogeneous Ecosystem Energy-balance Study Enabled by a High-density Extensive Array of Detectors (CHEESEHEAD) project IOPs are provided. The three IOP periods are July 9-13, Aug 20-23, and Sep 24-29. During these IOPs, UWKA conducted pre-defined cross-wind legs at ~400 m and 100 m the ground around the central tall tower site (45.9459, -90.2723; 470 m). Due to the limitations of CRL overlaps, data from 100m legs are challenging to proc
#> 14   This dataset provides information on interannual trends in annual maximum vegetation greenness from 1985 to 2019 for recently undisturbed areas in the boreal forest biome. Multi-decadal changes in remotely sensed vegetation greenness provide evidence of an emerging boreal biome shift driven by climate warming. Annual maximum vegetation greenness was assessed at about 100,000 random sample locations using an ensemble of spectral vegetation indices (NDVI, EVI2, kNDVI, and NIRv) derived from Landsat products. The dataset provides raster data summarizing vegetation greenness trends for sample loca
#> 15   The U.S. Geological Survey (USGS) computed rasters of pre-solved values for the watersheds draining to the pixel delineation point representing the watershed's mean maximum and minimum January temperature from PRISM 1981-2010 4km data (resampled to 30m resolution). These values, which cover the conterminous United States, will be served in the National StreamStats Fire-Hydrology application to describe delineated watersheds (https://streamstats.usgs.gov/). The StreamStats application provides access to spatial analysis tools that are useful for water-resources planning and management, and for 
#> 16   The baobab tree (Adansonia digitata L.) is an integral part of rural livelihoods throughout the African continent. However, the combined effects of climate change and increasing global demand for baobab products are currently exerting pressure on the sustainable utilization of these resources. Here we employ sub-meter resolution satellite imagery to identify nearly 3 million baobab trees in the Sahel, a dryland region of 1.5 million km2. This achievement is considered an essential step towards improving valuable woody species' management and monitoring system. The map's overall underestimate b
#> 17   Micrometeorological monitoring has taken place at the site MM1 since 2000. In 2011 an energy balance mast was put up about five meters East of the existing eddy covariance mast. The mast is located on a well drained Cassiope heath, about 150 meters North of the 'Climate station' (operated by ClimateBasis). Data is recorded every half hour. In September 2015 a new temperatur rod with 16 BetaTherm thermistors (measuring temperature for every 10 cm) was installed adjacent to the energy balance mast, in order to improve the snow temperature measurements, at the site. In August 2016, NDVI is measur
#> 18   Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets: These data include all datasets published for 'CMIP6.AerChemMIP.NASA-GISS.GISS-E2-1-H.ssp370-lowNTCF' with the full Data Reference Syntax following the template 'mip_era.activity_id.institution_id.source_id.experiment_id.member_id.table_id.variable_id.grid_label.version'. The GISS-E2.1H climate model, released in 2019, includes the following components: aerosol: Varies with physics-version (p==1 none, p==3 OMA, p==4 TOMAS, p==5 MATRIX), atmos: GISS-E2.1 (2.5x2 degree; 144 x 90 longitude/latitude; 40 levels; top level 0.1 hPa), atm
#> 19   The dataset consists of estimated sea surface temperature (SST) obtained as the output of a machine learning model. Thermal infrared data from the Sentinel-3 mission of the Copernicus programme of the European Union, together with in situ sea-truth temperature measurements provided by colleagues at UNIGE-DISTAV and ENEA, are used to train the model within a supervised machine learning framework Full metadata: https://erddap.s4raise.it/erddap/info/unige-diten_sea_surface_temperature_final_output_MondrianForest_20220307T093204/index.htmlThis dataset is part of the RAISE Spoke 3 project outcomes.
#> 20   The Lambert Glacier Basin (LGB) series of five oversnow traverses were conducted from 1989-95. Ten metre depth (10 m) firn temperatures, as a proxy indicator of annual mean surface temperature at a site, were recorded approximately every 30 km along the 2014 km main traverse route from LGB00 (68.6543 S, 61.1201 E) near Mawson Station, to LGB72 (69.9209 S, 76.4933 E) near Davis Station. 10 m depth firn temperatures were recorded manually in field notebooks and the data transferred to spreadsheet files (MS Excel). Summary data (30 km spatial resolution) can be obtained from CRC Research Note No.
#> 21                  Nighttime Land Surface Temperature (LST) are derived from the ~1km MODIS [MOD11A2 v6.1](https://lpdaac.usgs.gov/products/mod11a2v061/) products. The 8-daily composites are converted to degrees Celsius and then gap-filled using the approach outlined in [Weiss et al (2014)](https://doi.org/10.1016/j.isprsjprs.2014.10.001) to eliminate missing data caused by factors such as cloud cover. After gap-filling the data was clipped to thresholds of [-100, 100] to ensure valid values. The gap-filled 8-daily ~1km outputs are then aggregated temporally to produce monthly and annual products.
#> 22                                                                                                                                                                                                                                                                                                                                                                                                                                                                This Collection provides Sentinel-3 SLSTR Level-2 Water Surface Temperature products containing data on sea surface temperature measurements on a 1km grid.
#> 23                      Digital Earth Africa’s NDVI climatology product represents the long-term average baseline condition of vegetation for every Landsat pixel over the African continent. Both mean and standard deviation NDVI climatologies are available for each calender month. Some key features of the product are: - NDVI climatologies were developed using harmonized Landsat 5,7,and 8 satellite imagery. - Mean and standard deviation NDVI climatologies are produced for each calender month, using a temporal baseline period from 1984-2020 (inclusive) - Datasets have a spatial resolution of 30 metres
#> 24   The *CLIMTAG Precipitation* indicator represents the precipitation derived from ERA5 reanalysis (past) and CMIP6 climate projections (future) under SSP1-2.6, SSP2-4.5, and SSP5-8.5 scenarios. Annual map (ANNUAL_MAP): annual precipitation sum (mm/year) as spatial GeoTIFFs at reference years 1996–2086 (every 10 years), with ensemble percentiles P10/P25/median/P75/P90. ## Past (ERA5 reference) Daily precipitation totals are fetched from the ERA5 reanalysis (CDS) for the reference temporal extent (1981–2010) window covers the historical anchor). The daily timeseries is temporally aggregated to ann
#> 25   The MOD21A1D dataset is produced daily from daytime Level 2 Gridded (L2G) intermediate LST products at a spatial resolution of 1,000 meters. The L2G process maps the daily MOD21 swath granules onto a sinusoidal MODIS grid and stores all observations falling over a gridded cell for a given day. The MOD21A1 algorithm sorts through these observations for each cell and estimates the final LST value as an average from all observations that are cloud free and have good LST&E accuracies. The daytime average is weighted by the observation coverage for that cell. Only observations having an observation
#> 26   The MYD11A2 V6.1 product provides an average 8-day land surface temperature (LST) in a 1200 x 1200 kilometer grid. Each pixel value in MYD11A2 is a simple average of all the corresponding MYD11A1 LST pixels collected within that 8 day period. The MYD11A2 does a simple averaging of all daily LST values, without any filtering for specific QA bits. Each of the MYD11A2 QA values are set based on what majority of input daily QA values are for any given pixel. The 8 day compositing period was chosen because twice that period is the exact ground track repeat period of the Terra and Aqua platforms. In
#> 27   The NASA Suomi National Polar-Orbiting Partnership (Suomi NPP) Visible Infrared Imaging Radiometer Suite (VIIRS) Land Surface Temperature and Emissivity (LST&E) Day Version 1 product (VNP21A1D) is compiled daily from daytime Level 2 Gridded (L2G) intermediate products. The L2G process maps the daily VNP21 swath granules onto a sinusoidal MODIS grid and stores all observations overlapping a gridded cell for a given day. The VNP21A1 algorithm sorts through all these observations for each cell and estimates the final LST value as an average from all cloud-free observations that have good LST accu
#> 28   The NASA Suomi National Polar-Orbiting Partnership (Suomi NPP) Visible Infrared Imaging Radiometer Suite (VIIRS) Land Surface Temperature and Emissivity (LST&E) Night Version 1 product (VNP21A1N) is compiled daily from nighttime Level 2 Gridded (L2G) intermediate products. The L2G process maps the daily VNP21 swath granules onto a sinusoidal MODIS grid and stores all observations overlapping a gridded cell for a given night. The VNP21A1 algorithm sorts through all these observations for each cell and estimates the final LST value as an average from all cloud-free observations that have good LS
#> 29   The Suomi National Polar-orbiting Partnership (SNPP) Visible Infrared Imaging Radiometer Suite (VIIRS) supports a Day-Night Band (DNB) sensor that provides global daily measurements of nocturnal visible and near-infrared (NIR) light that are suitable for Earth system science and applications. The VIIRS DNB's ultra-sensitivity in lowlight conditions enables us to generate a new set of science-quality nighttime products that manifest substantial improvements in sensor resolution and calibration when compared to the previous era of Defense Meteorological Satellite Program/Operational Linescan Sys
#> 30   Long-term MODIS LST day-time and night-time differences at 1 km based on the 2000-2017 time series Derived using the [data.table package and quantile function in R](https://gitlab.com/openlandmap/global-layers/tree/master/input_layers/MOD11A2). For more info about the MODIS LST product see [this page](https://lpdaac.usgs.gov/products/mod11a2v006/). Antarctica is not included. To access and visualize maps outside of Earth Engine, use [this page](https://opengeohub.org/about-openlandmap). If you discover a bug, artifact or inconsistency in the LandGIS maps or if you have a question please use th
#> 31 Monthly precipitation in mm at 1 km resolution based on [SM2RAIN-ASCAT 2007-2018](https://doi.org/10.5281/zenodo.2615278), IMERG, CHELSA Climate, and WorldClim. [Downscaled to 1 km resolution using gdalwarp](https://gitlab.com/openlandmap/global-layers/tree/master/input_layers/clim1km) (cubic splines) and an average between [WorldClim](https://www.worldclim.org/data/worldclim21.html), [CHELSA Climate](https://chelsa-climate.org/), and [IMERG monthly product](https://gpm.nasa.gov/data/imerg) (see, e.g, ""3B-MO-L.GIS.IMERG.20180601.V05B.tif""). 3x higher weight is given to the SM2RAIN-ASCAT data s
#> 32                                                                                                                                                                                                                                                                                                                                              The daily high of the air temperature in July in the diurnal cycle (1981-2010) (for detailed explanations see «Air temperature July 1961-1990»). The resulting map has a spatial resolution of 25 m x 25 m. It was used for modelling altitudinal belts of forest vegetation.
#> 33                                              Mean daily temperature high in July (period 2070-2099). The temperature increase of the climate scenario was added to the map «Air temperature July 1981-2010». Among the representative concentration pathways, RCP 4.5 with the model combination SMHI-RCA_MPIESM_EUR44 was selected as a projection for moderate climate change (NCCS 2018; Provision of the data by Remund et al. 2020) to calculate the temperature increase in the future. The resulting map has a spatial resolution of 25 m x 25 m. It was used for modelling altitudinal belts of forest vegetation.
#> 34   The Wind Atlas of Switzerland describes the wind conditions at five different heights above the ground: 50, 75, 100, 125 and 150 metres. The data are based on a nation-wide modelling system with a horizontal grid width of 100 metres. The modelled average annual wind speed is depicted in the atlas at each grid point. The classification of wind speeds into categories can be approximated with the aid of Weibull parameters A (scale parameter) and k (shape parameter). It is not possible to directly derive the average wind speed from the Weibull parameters because the result is only an approximation
#> 35                                                                                                                                                                                                      Analysis of temperature, humidity, wind, pressure, radiation, pollen concentration and other meteorological variables at 1 km grid resolution, generated by the KENDA-CH1 data assimilation system. The dataset also includes KENDA-CH1 1-hour First Guess estimates for precipitation, radiation and other variables. Analyses and First Guess estimates are updated hourly and are available for the last 24 hours.
#> 36                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     gridded raster / map product [soil, vegetation · North America · 1 km]
#> 37                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            time series [China · 2003–2020]
#>    in_biodiversity_catalogue year_flag  core
#> 1                      FALSE           FALSE
#> 2                      FALSE            TRUE
#> 3                      FALSE            TRUE
#> 4                      FALSE            TRUE
#> 5                      FALSE            TRUE
#> 6                      FALSE            TRUE
#> 7                      FALSE            TRUE
#> 8                      FALSE            TRUE
#> 9                      FALSE            TRUE
#> 10                     FALSE            TRUE
#> 11                     FALSE            TRUE
#> 12                     FALSE            TRUE
#> 13                     FALSE            TRUE
#> 14                     FALSE            TRUE
#> 15                     FALSE            TRUE
#> 16                      TRUE            TRUE
#> 17                     FALSE           FALSE
#> 18                     FALSE            TRUE
#> 19                     FALSE            TRUE
#> 20                     FALSE            TRUE
#> 21                     FALSE            TRUE
#> 22                     FALSE            TRUE
#> 23                     FALSE            TRUE
#> 24                     FALSE            TRUE
#> 25                     FALSE            TRUE
#> 26                     FALSE            TRUE
#> 27                     FALSE            TRUE
#> 28                     FALSE            TRUE
#> 29                     FALSE            TRUE
#> 30                     FALSE            TRUE
#> 31                     FALSE            TRUE
#> 32                     FALSE            TRUE
#> 33                     FALSE            TRUE
#> 34                     FALSE            TRUE
#> 35                     FALSE            TRUE
#> 36                     FALSE            TRUE
#> 37                     FALSE            TRUE
# layers that cover the whole of Korea
gd_filter(cat, bbox = c(124, 33, 131, 39), bbox_mode = "contains", core = TRUE)
#>       entry_id
#> 1   GDC0027986
#> 2   GDC0034445
#> 3   GDC0037111
#> 4   GDC0037711
#> 5   GDC0037884
#> 6   GDC0053305
#> 7   GDC0068935
#> 8   GDC0072884
#> 9   GDC0073008
#> 10  GDC0073021
#> 11  GDC0073124
#> 12  GDC0073360
#> 13  GDC0076153
#> 14  GDC0076235
#> 15  GDC0077190
#> 16  GDC0077649
#> 17  GDC0080562
#> 18  GDC0102735
#> 19  GDC0103633
#> 20  GDC0104663
#> 21  GDC0161293
#> 22  GDC0161506
#> 23  GDC0162599
#> 24  GDC0208402
#> 25  GDC0210780
#> 26  GDC0212232
#> 27  GDC0212259
#> 28  GDC0219763
#> 29  GDC0219851
#> 30  GDC0219934
#> 31  GDC0220133
#> 32  GDC0225950
#> 33  GDC0229316
#> 34  GDC0229571
#> 35  GDC0231420
#> 36  GDC0232017
#> 37  GDC0232065
#> 38  GDC0233702
#> 39  GDC0240678
#> 40  GDC0247525
#> 41  GDC0248578
#> 42  GDC0248591
#> 43  GDC0248690
#> 44  GDC0248788
#> 45  GDC0250094
#> 46  GDC0253027
#> 47  GDC0253167
#> 48  GDC0253218
#> 49  GDC0254376
#> 50  GDC0254682
#> 51  GDC0254854
#> 52  GDC0255686
#> 53  GDC0255904
#> 54  GDC0256036
#> 55  GDC0256119
#> 56  GDC0257213
#> 57  GDC0258561
#> 58  GDC0258563
#> 59  GDC0258590
#> 60  GDC0258602
#> 61  GDC0258609
#> 62  GDC0258622
#> 63  GDC0258643
#> 64  GDC0258656
#> 65  GDC0258663
#> 66  GDC0258692
#> 67  GDC0258696
#> 68  GDC0258704
#> 69  GDC0258717
#> 70  GDC0258780
#> 71  GDC0258782
#> 72  GDC0258797
#> 73  GDC0258799
#> 74  GDC0258834
#> 75  GDC0258851
#> 76  GDC0258852
#> 77  GDC0258861
#> 78  GDC0258871
#> 79  GDC0258885
#> 80  GDC0258892
#> 81  GDC0258903
#> 82  GDC0258914
#> 83  GDC0258977
#> 84  GDC0258980
#> 85  GDC0259032
#> 86  GDC0259035
#> 87  GDC0259081
#> 88  GDC0259098
#> 89  GDC0259120
#> 90  GDC0259144
#> 91  GDC0259154
#> 92  GDC0259184
#> 93  GDC0259198
#> 94  GDC0259205
#> 95  GDC0259274
#> 96  GDC0259286
#> 97  GDC0259295
#> 98  GDC0259360
#> 99  GDC0259377
#> 100 GDC0259393
#> 101 GDC0259495
#> 102 GDC0259515
#> 103 GDC0259539
#> 104 GDC0259552
#> 105 GDC0259591
#> 106 GDC0259602
#> 107 GDC0260586
#> 108 GDC0260648
#> 109 GDC0260655
#> 110 GDC0260662
#> 111 GDC0260697
#> 112 GDC0260700
#> 113 GDC0260719
#> 114 GDC0260732
#> 115 GDC0260743
#> 116 GDC0260747
#> 117 GDC0260752
#> 118 GDC0260782
#> 119 GDC0260790
#> 120 GDC0260802
#> 121 GDC0260811
#> 122 GDC0260842
#> 123 GDC0260870
#> 124 GDC0260884
#> 125 GDC0260936
#> 126 GDC0260986
#> 127 GDC0261009
#> 128 GDC0261012
#> 129 GDC0261045
#> 130 GDC0261078
#> 131 GDC0261214
#> 132 GDC0261232
#> 133 GDC0261242
#> 134 GDC0261262
#> 135 GDC0261366
#> 136 GDC0261374
#> 137 GDC0261377
#> 138 GDC0261458
#> 139 GDC0261535
#> 140 GDC0261582
#> 141 GDC0261633
#> 142 GDC0261748
#> 143 GDC0261761
#> 144 GDC0261762
#> 145 GDC0261764
#> 146 GDC0261772
#> 147 GDC0261838
#> 148 GDC0261839
#> 149 GDC0261844
#> 150 GDC0261845
#> 151 GDC0261877
#> 152 GDC0261879
#> 153 GDC0261889
#> 154 GDC0261890
#> 155 GDC0261948
#> 156 GDC0261951
#> 157 GDC0262000
#> 158 GDC0262051
#> 159 GDC0262057
#> 160 GDC0262114
#> 161 GDC0262133
#> 162 GDC0262138
#> 163 GDC0262189
#> 164 GDC0262254
#> 165 GDC0262805
#> 166 GDC0262880
#> 167 GDC0262912
#> 168 GDC0262916
#> 169 GDC0262917
#> 170 GDC0262929
#> 171 GDC0262996
#> 172 GDC0263124
#> 173 GDC0263126
#> 174 GDC0263137
#> 175 GDC0263244
#> 176 GDC0263255
#> 177 GDC0263430
#> 178 GDC0263469
#> 179 GDC0263525
#> 180 GDC0263629
#> 181 GDC0263710
#> 182 GDC0263744
#> 183 GDC0263748
#> 184 GDC0263790
#> 185 GDC0273676
#> 186 GDC0279381
#>                                                                                                                                                                                                                                                                                                                                                                                                         title
#> 1                                                                                                                                                                                                                                                                                                                                                            ERA-interim reanalysis debiased at FLUXNET sites
#> 2                                                                                                                                                                                                                                                                                                        Early instrumental time series of global precipitation measurements between 1677-2021, link to files
#> 3                                                                                                                                                                                                                                                                                                                               Global morphological characterisation of modern asymmetric submarine channels
#> 4                                                                                                                                                                                                                                                                                                                                IPSL-CM5A-MR model output prepared for CMIP5 amip experiment, served by ESGF
#> 5                                                                                                                                                                                                                                                                                                                              NOAA GFDL GFDL-CM3, historical experiment output for CMIP5 AR5, served by ESGF
#> 6                                                                                                                                                                                                                                                                                                                                                  Stress equivalent NWP reference wind for scatterometer use
#> 7                                                                                                                                                                                                                                                                                                                                                       AIRS Daytime Ch4 306mb Satellite Imagery. Version 1.0
#> 8                                                                                                                                                                                                                                                                                                                                   IPCC DDC: CNRM-CERFACS CNRM-ESM2-1 model output prepared for CMIP6 CDRMIP
#> 9                                                                                                                                                                                                                                                                                                                                         IPCC DDC: NASA-GISS GISS-E2.1G model output prepared for CMIP6 CMIP
#> 10                                                                                                                                                                                                                                                                                                                                              IPCC DDC: CCCma CanESM5 model output prepared for CMIP6 C4MIP
#> 11                                                                                                                                                                                                                                                                                                                                         IPCC DDC: NCAR CESM2-FV2 model output prepared for CMIP6 CMIP amip
#> 12                                                                                                                                                                                                                                                                                                                                 IPCC DDC: CCCma CanESM5 model output prepared for CMIP6 ScenarioMIP ssp119
#> 13                                                                                                                                                                                                                     GHS-WUP-MTUC R2025A – GHS-WUP multitemporal urban centres, obtained from the Degree of Urbanisation grids (GHS-WUP-DEGURBA R2025A) and linked across epochs, multitemporal (1950-2100)
#> 14                                                                                                                                                                                                                                                                                                         GDO Standardized Precipitation Index CHIRPS, 12-month accumulation period (SPI-12) (version 3.0.0)
#> 15                                                                                                                                                                                                                                                                                                             GMIS - VIIRS Monthly climatology particulate backscattering coefficient at 443nm (4km) in m^-1
#> 16                                                                                                                                                                                                                                                                                                                                                      GDO Soil Moisture Index Anomaly (SMA) (version 3.0.1)
#> 17                                                                                                                                                                                                                                                                                                                             Land Surface Model (LSM 1.0) for Ecological, Hydrological, Atmospheric Studies
#> 18                                                                                                                                                                                                                                                                                                                                                                 Global Land Monthly Precipitation Analyses
#> 19                                                                                                                                                                                                                                                                                                                                        Arctic Water Vapor Channel Satellite Composite Imagery, Version 1.0
#> 20                                                                                                                                                                                                                                                                                                                                    ERA40 T85 Monthly Mean Analysis Fields on Model Levels, created at NCAR
#> 21                                                                                                                                                                                                                                                                                                                                    HadEX3: Global land-surface climate extremes indices v3.0.4 (1901-2018)
#> 22                                                                                                                                                                                                                                                                                                                     HadISD: Global sub-daily, surface meteorological station data, 1931-2024, v3.4.1.2024f
#> 23                                                                                                                                                                                                                                                                                                                            Deep-Time Model Intercomparison Project (DeepMIP) Eocene model data version 1.0
#> 24                                                                                                                                                                                                                                                                                                                              Global Monthly and Seasonal Urban and Land Backscatter Time Series, 1993-2020
#> 25                                                                                                                                                                                                                                                                                             Global Annual PM2.5 Grids from MODIS, MISR, SeaWiFS and VIIRS Aerosol Optical Depth (AOD), 1998-2022, V5.GL.04
#> 26                                                                                                                                                                                                                                                                                                                     Underway physical oceanography and carbon dioxide measurements during PYXIS cruise […]
#> 27                                                                                                                                                                                                                                                                                                                     Underway physical oceanography and carbon dioxide measurements during MIRAI cruise […]
#> 28                                                                                                                                                                                                                                                                                                                                        AMSR-E/Aqua Monthly L3 Global Snow Water Equivalent EASE-Grids V002
#> 29                                                                                                                                                                                                                                                                                                                                                               ACCLIP WB-57 Aircraft In-situ Trace Gas Data
#> 30                                                                                                                                                                                                                                                                                                                                                                                POLARIS Analysis Model Data
#> 31                                                                                                                                                                                                                                                                                                                                SMAP L1C Radiometer Half-Orbit 36 km EASE-Grid Brightness Temperatures V006
#> 32                                                                                                                                                                                                                                                                                                                           HadCM3 Climate Simulation - Anthropogenic Forcing ensemble (Historical / SRESB2)
#> 33                                                                                                                                                                                                                                                                                                                                                                 Statistics of Temperature in 1 degree Mesh
#> 34                                                                                                                                                                                                                                                                                                                                                         UNH, GRDC, Global Composite Runoff Data Set (v1.0)
#> 35                                                                                                                                                                                                                                                                                                                                                                                           ETM+ (1999-2003)
#> 36                                                                                                                                                                                                                                                                                      THIR/Nimbus-4 Images of Daytime and Nighttime Brightness Temperature at 6.7 microns on 70 mm Film V001 (THIRN4IMCH67)
#> 37                                                                                                                                                                                                                                                                                                                                                           TOVS LMD 5 DAY GRIDS from NOAA-10 V01 (TOVSB5NG)
#> 38                                                                                                                                                                                                                                                                                                                            GLDAS VIC Land Surface Model L4 3 hourly 1.0 x 1.0 degree V2.0 (GLDAS_VIC10_3H)
#> 39                                                                                                                                                                                                                                                                      WIND DIRECTION, pH and other data from WINNEBAGO, HUMBOLDT and other platforms from 1963-09-11 to 1966-12-20 (NCEI Accession 6600000)
#> 40                                                                                                                                                                                                                                                                                                       NOAA/WDS Paleoclimatology - Schmittner et al. 2007 Ocean Oxygen and Nitrogen Cycle Model Simulations
#> 41                                                                                                                                                                                                                                                                                                                                                     NESDIS Blended Total Precipitable Water (TPW) Products
#> 42                                                                                                                                                                                                                                                                                                                                       NOAA High-Resolution Sea Surface Temperature (SST) Analysis Products
#> 43                                                                                                                                                                                                                                                                                                             NOAA Geostationary Operational Environmental Satellite (GOES) I-M and N-P Series Block 11 Data
#> 44                                                                                                                                                                                                                                                                                                                                                                                      WorldView ESA archive
#> 45                                                                                                                                                                                                                                                                                                                                                                Monthly average polar sea-ice concentration
#> 46                                                                                                                                                                                                                                                                                                GPM AMSU-B on NOAA 16 Common Calibrated Brightness Temperatures L1C 1.5 hours 16 km V07 (GPM_1CNOAA16AMSUB)
#> 47                                                                                                                                                                                                                                                                            NASA MEASURES Precipitation Ensemble based on SSM/I DMSP F11 NASA PPS L1C V06 Tbs 1-orbit L2 Swath 12x12km V1 (PRECIP_SSMI_F11)
#> 48                                                                                                                                                                                                                                                                                                                Aquarius Official Release Level 3 Sea Surface Density Standard Mapped Image Daily Data V5.0
#> 49                                                                                                                                                                                                                                                                                                                                    GCOM-C/SGLI L2 Statistics-Land Surface Reflectance(RS03) (1-Month,250m)
#> 50                                                                                                                                                                                                                                                                                                                              GCOM-C/SGLI L3 Map Atmospheric corrected reflectance(RN11) (1-Month,1/24 deg)
#> 51                                                                                                                                                                                                                                                                                                                             GCOM-C/SGLI L3 Binned Atmospheric corrected reflectance(RN08) (1-Day,1/24 deg)
#> 52                                                                                                                                                                                                                                                                                                                          TROPESS Chemical Reanalysis SO2 6-Hourly 3-dimensional Product V1 (TRPSCRSO26H3D)
#> 53                                                                                                                                                                                                                                                                                                                                              TROPICS05 L2A Unified Resolution Brightness Temperatures V0.2
#> 54                                                                                                                                                                                                                                                                                                         JPSS-2 CrIS IMG: Collocated VIIRS level 1 / cloud mask statistical summary V3.0 (SNDRJ2CrISL1BIMG)
#> 55                                                                                                                                                                                                                                                      JPL GRACE and GRACE-FO Mascon Ocean, Ice, and Hydrology Equivalent Water Height Coastal Resolution Improvement (CRI) Filtered Release 06.3 Version 04
#> 56                                                                                                                                                                                                                                                              GNSS radio occultation L2A bending angle, refractivity, and dry pressure for PLANETIQ as contributed by UCAR, V2.0 (gnssro_planetiq_ucar_l2a)
#> 57                                                                                                                                                                                                                                                                                                WorldPop Global Project Population Data (R2025A): Estimated Age and Sex Structures per 100x100m Grid Square
#> 58                                                                                                                                                                                                                                                                                                                                          GSMaP Operational: Global Satellite Mapping of Precipitation - V6
#> 59                                                                                                                                                                                                                                                                                                                                                    Copernicus Global Ocean Bio-Geo-Chemical Forecast - CAR
#> 60                                                                                                                                                                                                                                                                                                                                     Copernicus Global In-situ Observations of Ocean Currents - Radar Total
#> 61                                                                                                                                                                                                                                                                                                    Global Ocean Colour: Bio-Geo-Chemical, L4, from Satellite Observations, Transparency, Multi-Sensor, 4KM
#> 62                                                                                                                                                                                                                                                                                                                                                        Sentinel-5P NRTI CO: Near Real-Time Carbon Monoxide
#> 63                                                                                                                                                                                                                                                                                                                                                                                      Global SRTM Landforms
#> 64                                                                                                                                                                                                                                                                                                                                      Copernicus Atmosphere Monitoring Service (CAMS) Global Near-Real-Time
#> 65                                                                                                                                                                                                                                                                                                                                                    ERA5-Land Monthly Aggregated - ECMWF Climate Reanalysis
#> 66                                                                                                                                                                                                                                                                                                        FAO GAUL 500m Simplified: Global Administrative Unit Layers 2025, Second-Level Administrative Units
#> 67                                                                                                                                                                                                                                                                                                                                                                            Tree proximate people (TPP) 1.0
#> 68                                                                                                                                                                                                                                                                                                                                                       WAPOR Actual Evapotranspiration and Interception 3.0
#> 69                                                                                                                                                                                                                                                                                                                                                                       Global Flood Database v1 (2000-2018)
#> 70                                                                                                                                                                                                                                                                                                                                                                        GCOM-C/SGLI L3 Leaf Area Index (V2)
#> 71                                                                                                                                                                                                                                                                                                                                                               GCOM-C/SGLI L3 Land Surface Temperature (V1)
#> 72                                                                                                                                                                                                                                                                                                                                                                    JRC Global Surface Water Metadata, v1.4
#> 73                                                                                                                                                                                                                                                                                                                                                                         JRC Monthly Water Recurrence, v1.4
#> 74                                                                                                                                                                                                                                                                                                                                                       Landsat Collection 2 Tier 1 Level 2 Annual Composite
#> 75                                                                                                                                                                                                                                                                                                                                                               USGS Landsat 8 Level 2, Collection 2, Tier 2
#> 76                                                                                                                                                                                                                                                                                                                                                         USGS Landsat 8 Collection 2 Tier 2 TOA Reflectance
#> 77                                                                                                                                                                                                                                                                                                                                           USGS Landsat 7 Collection 2 Tier 1 and Real-Time data Raw Scenes
#> 78                                                                                                                                                                                                                                                                                                                                                          USGS Landsat 3 MSS Collection 2 Tier 1 Raw Scenes
#> 79                                                                                                                                                                                                                                                                                                                                                      USGS Landsat 5 TM Collection 2 Tier 1 TOA Reflectance
#> 80                                                                                                                                                                                                                                                                                                                                                   GEDI L4A Raster Aboveground Biomass Density, Version 2.1
#> 81                                                                                                                                                                                                                                                                                                                                                            MERIT Hydro: Supplementary Visualization Layers
#> 82                                                                                                                                                                                                                                                                                                                                                                                     MODIS Terra Daily NDVI
#> 83                                                                                                                                                                                                                                                                                                                                       GOES-17 FDCC Series ABI Level 2 Fire/Hot Spot Characterization CONUS
#> 84                                                                                                                                                                                                                                                                                                                                     GOES-17 MCMIPF Series ABI Level 2 Cloud and Moisture Imagery Full Disk
#> 85                                                                                                                                                                                                                                                                                                                                                     Tsinghua FROM-GLC Year of Change to Impervious Surface
#> 86                                                                                                                                                                                                                                                                                                 CHIRPS Precipitation Pentad: Climate Hazards Center InfraRed Precipitation With Station Data (Version 3.0)
#> 87                                                                                                                                                                                                                                                                                                                                                       HUC04: USGS Watershed Boundary Dataset of Subregions
#> 88                                                                                                                                                                                                                                                                                                                        geoBoundaries: Political administrative boundaries at District level (ADM1), v6.0.0
#> 89                                                                                                                                                                                                                                                                                                                                                                             WWF HydroATLAS Basins Level 09
#> 90                                                                                                                                                                                                                                                                                                                                                                              WWF HydroSHEDS Basins Level 9
#> 91                                                                                                                                                                                                                                                                                                                                                                              Overture Maps - Places: Place
#> 92                                                                                                                                                                                                                                                                                                                                                       Global Wetland Watch Multiannual Wetland Typology v1
#> 93                                                                                                                                                                                                                                                                                                               LST Night: Malaria Atlas Project Gap-Filled Nighttime Land Surface Temperature (8-Daily 1km)
#> 94                                                                                                                                                                                                                                                                                                                                    TCW: Malaria Atlas Project Gap-Filled Tasseled Cap Wetness (Annual 1km)
#> 95                                                                                                                                                                                                                                                                                                                              CIL Global Downscaled Projections for Climate Impacts Research (CC-BY-SA-4.0)
#> 96                                                                                                                                                                                                                                                                                                                                                                                             ESA WorldCover
#> 97                                                                                                                                                                                                                                                                                                                                              Harmonized Landsat Sentinel-2 (HLS) Version 2.0, Landsat Data
#> 98                                                                                                                                                                                                                                                                                                                                           Sentinel-3 10-Day Surface Reflectance and NDVI (SPOT VEGETATION)
#> 99                                                                                                                                                                                                                                                                                                                                                                       Copernicus Contributing Missions SAR
#> 100                                                                                                                                                                                                                                                                                                CLMS Normalized Difference Vegetation Index (NDVI) Long-Term Statistics (LTS) Global 1km 10-daily V2 (COG)
#> 101                                                                                                                                                                                                                                                                                                                                                     MODIS Terra Leaf Area Index FPAR 8-Day L4 Global 500m
#> 102                                                                                                                                                                                                                                                                                                                                                                        Sentinel-1 Single Look Complex: WV
#> 103                                                                                                                                                                                                                                                                                                                                                          Sentinel-3 SLSTR Water Surface Temperature (NRT)
#> 104                                                                                                                                                                                                                                                                                                                                                      Sentinel-3 SRAL Land Radar Altimetry - Sea Ice (NRT)
#> 105                                                                                                                                                                                                                                                                                                                                                                Sentinel-5P Level 1 Radiance Band 8 (RPRO)
#> 106                                                                                                                                                                                                                                                                                                                                                                        Sentinel-5P Level 2 Methane (NRTI)
#> 107                                                                                                                                                                                                                                                                                                                                                                                             E06SCT_L4_AWV
#> 108                                                                                                                                                                                                                                                                                                                                                                               Surface ocean carbon fields
#> 109                                                                                                                                                                                                                                                                                                                              Global Ocean Hourly Sea Surface Wind and Stress from Scatterometer and Model
#> 110                                                                                                                                                                                                                                                                                                                                                                                    GOCE Thermosphere Data
#> 111                                                                                                                                                                                                                                                                                                                                                GOSAT-GW/AMSR3 L3 Total Precipitable Water (1-Day,25km,EG)
#> 112                                                                                                                                                                                                                                                                                                                                              GOSAT-GW/AMSR3 L3 Total Precipitable Water (1-Month,10km,PS)
#> 113                                                                                                                                                                                                                                                                                                                          ESA WorldCover Sentinel-2 yearly SWIR median composite 2021, 20 meter COG format
#> 114                                                                                                                                                                                                                                                                                                                               ESA WorldCover Sentinel-2 RGBNIR median composite 2021, 10 meter COG format
#> 115                                                                                                                                                                                                                                                                                                                               ESA WorldCover Sentinel-1 GAMMA0 median composite 2021, 10 meter COG format
#> 116                                                                                                                                                                                                                                                                                                                                                                Sentinel-5P Level-3 SO2 Daily Product - V2
#> 117                                                                                                                                                                                                                                                                                                               IPERLITE L2A top of canopy (TOC) reflectance hyperspectral products, COG format - Version 1
#> 118                                                                                                                                                                                                                                                                                                                                            Sentinel-5P Level-3 NO2 European with CAMS Yearly Product - V2
#> 119                                                                                                                                                                                                                                                                                                                                         CLIMATE APPLICATIONS: Ocean Fluxes, Validation Of Ocean Modelling
#> 120                                             GOMOS AERGOM extinction profile record. CLIMATE APPLICATIONS: reduction in uncertainty of the quantitative role of aerosols in climate forcing; validate and improve the capability of climate simulation models and reanalyses to represent aerosol effects; monitoring volcanic ash and forecasting its dispersion for aviation; polar stratospheric clouds
#> 121                                                                                                                    NOAA Climate Data Record (CDR) of Leaf Area Index (LAI) and Fraction of Absorbed Photosynthetically Active Radiation (FAPAR), Version 4. CLIMATE APPLICATIONS: - Evaluating vegetation stress - Forecasting agricultural yields - Forestry and crop management - Carbon cycle modeling
#> 122                                                                                                                                                                                                                                                                    CLAAS. CLIMATE APPLICATIONS: Climate research, NMHSs, government agencies, private and public sector WCRP ACPC initiative, FP7 EURO-4M
#> 123                                                                                                                                                                                                                                                                                  CLIMATE APPLICATIONS: Climate change, surface hydrologic modeling, biogeochemical cycling, water supply and availability
#> 124                                                                                                                                                                                                                                                                                                                                            POLDER3 Aerosol Properties L3 (Monthly). CLIMATE APPLICATIONS:
#> 125                                                                                                                                                                                                                                                                                                CLIMATE APPLICATIONS: Product is used for assimilation into NWP models for global and regional reanalysis.
#> 126                                                  CLIMATE APPLICATIONS: - Cryospheric applications involving the monitoring of snow and sea ice albedo (e.g. validation of snow/ice albedo parameterizations in climate models). - Global and regional climate change studies. - Monitoring and analysis of the earths radiation budget. - Validation of regional and global climate models (e.g. ECHAM5).
#> 127                                                                                                                                                                                                                                                                       CLARA-A1. CLIMATE APPLICATIONS: global cloud climatologies climate research (monitoring and modelling), NMHSs & government agencies
#> 128                                                                                                                                                                     CLAAS 1. CLIMATE APPLICATIONS: Study of small, regional, and large scale cloud processes at temporal scales of hours to years Climate research, NMHSs, government agencies, private & public sector WCRP ACPC initiative, FP7 EURO-4M
#> 129 NOAA Climate Data Record (CDR) of Solar Spectral Irradiance (SSI), NRLSSI Version 2. CLIMATE APPLICATIONS: Solar spectral irradiance is of broad use to industrial, scientific, and government applications including renewable energy, water resources, hydrology, atmospheric chemistry, global climate models, stratospheric and stratospheric-climate models, and community radiative transfer models
#> 130                                                                                                                                                                                                                                                                                                                             Global Distribution and Morphology of Small Seamounts (Gevorgian et al. 2023)
#> 131                                                                                                                                                                                                                                                                                                                          GPWv411: National Identifier Grid (Gridded Population of the World Version 4.11)
#> 132                                                                                                                                                                                                                                                                                                                                    CLMS Gross Dry Matter Productivity (GDMP) Global 1km 10-daily V2 (COG)
#> 133                                                                                                                                                                                                                                                                                                                              CLMS Land Surface Temperature (LST) Daily Cycle Global 3km 10-daily V3 (COG)
#> 134                                                                                                                                                                                                                                                                                                                                       CLMS Snow Cover Extent (SCE) Northern Hemisphere 1km daily V1 (COG)
#> 135                                                                                                                                                                                                                                                                                                                                                                                   Sentinel 2 MSI Level 1C
#> 136                                                                                                                                                                                                                                                                                                                                                                          AMSU-A Level 1B - Metop - Global
#> 137                                                                                                                                                                                                                                                                                                                                     ASCAT Level 1 Sigma0 resampled at 12.5 km Swath Grid - Metop - Global
#> 138                                                                                                                                                                                                                                                                                                                                               ASCAT Winds and Soil Moisture at 12.5 km Swath Grid - Metop
#> 139                                                                                                                                                                                                                                                                                                                                                                                     FLEX Test L1 Products
#> 140                                                                                                                                                                                                                                                                                                                                                      Global SnowPack - Snow Cover Duration (SCD) - Yearly
#> 141                                                                                                                                                                                                                                                                                                                                                                                EarthCARE JAXA L2 Products
#> 142                                                                                                                                                                                                                                                                                                                        MOD21A1D.061 Terra Land Surface Temperature and 3-Band Emissivity Daily Global 1km
#> 143                                                                                                                                                                                                                                                                                                                                 MYD11A2.061 Aqua Land Surface Temperature and Emissivity 8-Day Global 1km
#> 144                                                                                                                                                                                                                                                                                                                                                    MYD13A1.061 Aqua Vegetation Indices 16-Day Global 500m
#> 145                                                                                                                                                                                                                                                                                                                                       MYD13A3.061 Aqua Vegetation Indices Monthly L3 Global 1 km SIN Grid
#> 146                                                                                                                                                                                                                                                                                                                                 MYD17A3HGF.061: Aqua Net Primary Production Gap-Filled Yearly Global 500m
#> 147                                                                                                                                                                                                                                                                                                                                                        VJ243MA3: BRDF/Albedo Daily L3 Global 1km SIN Grid
#> 148                                                                                                                                                                                                                                                                                                                                                     VNP09GA: VIIRS Surface Reflectance Daily 500m and 1km
#> 149                                                                                                                                                                                                                                                                                                                                       VNP21A1D.002: Day Land Surface Temperature and Emissivity Daily 1km
#> 150                                                                                                                                                                                                                                                                                                                                     VNP21A1N.002: Night Land Surface Temperature and Emissivity Daily 1km
#> 151                                                                                                                                                                                                                                                                                                                                    NOAA CDR VIIRS NDVI: Normalized Difference Vegetation Index, Version 1
#> 152                                                                                                                                                                                                                                                                                                                               CFSV2: NCEP Climate Forecast System Version 2, 6-Hourly Products Harmonized
#> 153                                                                                                                                                                                                                                                                                                                                               VNP43IA2: BRDF/Albedo Quality Daily L3 Global 500m SIN Grid
#> 154                                                                                                                                                                                                                                                                                                                                VNP46A1: VIIRS Daily Gridded Day Night Band 500m Linear Lat Lon Grid Night
#> 155                                                                                                                                                                                                                                                                                                                               OpenLandMap Long-term Land Surface Temperature Monthly Day-Night Difference
#> 156                                                                                                                                                                                                                                                                                                                                                                         OpenLandMap Precipitation Monthly
#> 157                                                                                                                                                                                                                                                                                                                                                                                     RapidEye Full Archive
#> 158                                                                                                                                                                                                                                                                                                                                                                                          Sentinel 3 SLSTR
#> 159                                                                                                                                                                                                                                                                                                                                                                            Sentinel-5P TROPOMI Methane L2
#> 160                                                                                                                                                                                                                                                                                                                                                                                              Swarm Mantle
#> 161                                                                                                                                                                                                                                                                                                                                                        Sentinel-2 Canopy Water Content (CWC) (tiles) - V2
#> 162                                                                                                                                                                                                                                                                                                                                            Sentinel-5P Level-3 NO2 European with CAMS Yearly Product - V2
#> 163                                                                                                                                                                                                                                                                                                                                                                                WorldClim BIO Variables V1
#> 164                                                                                                                                                                                                                               ESA Greenhouse Gases Climate Change Initiative (GHG_cci): Column-averaged carbon dioxide from TANSAT, generated with the OCFP algorithm, for global land areas, version 1.2
#> 165                                                                                                                                                                                                                                                                                                                                                                          CHELSA Climatologies Projections
#> 166                                                                                                                                                                                                                                                                                                                                                   WWF Oceans Futures - Fisheries Conflict Risk Assessment
#> 167                                                                                                                                                                                                                                                                                                                                                      EarthEnv - Derived topographic categorical variables
#> 168                                                                                                                                                                                                                                                                                                                                                                                        Medium Cloud Cover
#> 169                                                                                                                                                                                                                                                                                                                                                                                   Mean Sea Level Pressure
#> 170                                                                                                                                                                                                                                                                                                                                                                                            Wind (500 hPa)
#> 171                                                                                                                                                                                                                                                                                                                                                                             fc_percentile_albers_seasonal
#> 172                                                                                                                                                                                                                                                                                                                                                                                            Wind (750 hPa)
#> 173                                                                                                                                                                                                                                                                                                                                                                                            Wind (850 hPa)
#> 174                                                                                                                                                                                                                                                                                                                                                                                  Primary Wave Mean Period
#> 175                                                                                                                                                                                                                                                                                                                                                SPECTRE: 1_13 Livestock wet biomass, 1 km x 1 km (Paituli)
#> 176                                                                                                                                                                                                                                                                                                                                                     SPECTRE: 2_2 Forest loss trend, 1 km x 1 km (Paituli)
#> 177                                                                                                                                                                                                                                                                                                                                                                                           Maxar Open Data
#> 178                                                                                                                                                                                                                                                                                                                                                                                        Medium Cloud Cover
#> 179                                                                                                                                                                                                                                                                                                                                         MOD09GQ.061 & MYD09GQ.061: MODIS Surface Reflectance Daily (250m)
#> 180                                                                                                                                                                                                                                                                                                                                                                                        Earth Timelapse v0
#> 181                                                                                                                                                                                                                                                                                                                                                                              Sentinel-2 Yearly Mosaics V4
#> 182                                                                                                                                                                                                                                                                                                                                                                                                      SRTM
#> 183                                                                                                                                                                                                                                                                                                                                                                            SSL4EO Quarterly Embeddings V7
#> 184                                                                                                                                                                                                                                                                                                                                                                                           USGS 3DEP Lidar
#> 185                                                                                                                                                                                                                                                                                                                                    Gemeinde Künzell: planning, protected areas and land management layers
#> 186                                                                                                                                                                                                                                                                                                            Landesbetrieb Geoinformation und Vermessung (LGV) Hamburg: transport and infrastructure layers
#>                                                                                                                           link
#> 1                                                                                       https://doi.org/10.1594/pangaea.838234
#> 2                                                                                       https://doi.org/10.1594/pangaea.940876
#> 3                                                                                       https://doi.org/10.1594/pangaea.988633
#> 4                                                                                    https://doi.org/10.1594/wdcc/cmip5.ipimam
#> 5                                                                                    https://doi.org/10.1594/wdcc/cmip5.ngg3hi
#> 6                                                                                    https://doi.org/10.21944/era-interim_u10s
#> 7                                                                                      https://doi.org/10.26023/3t6h-j8s7-m80m
#> 8                                                                                  https://doi.org/10.26050/wdcc/ar6.c6cdcece1
#> 9                                                                                  https://doi.org/10.26050/wdcc/ar6.c6cmgigeg
#> 10                                                                                 https://doi.org/10.26050/wdcc/ar6.c6cmiccce
#> 11                                                                               https://doi.org/10.26050/wdcc/ar6.c6cmnrcesam
#> 12                                                                              https://doi.org/10.26050/wdcc/ar6.c6spccces119
#> 13                                                                https://doi.org/10.2905/1ea967e5-bedc-4cf3-a0b0-3851742ee7e2
#> 14                                                                                         https://doi.org/10.2905/jrc.0hhe4ag
#> 15                                                                                         https://doi.org/10.2905/jrc.f810228
#> 16                                                                                         https://doi.org/10.2905/jrc.nxwjpvg
#> 17                                                                                        https://doi.org/10.3334/ornldaac/807
#> 18                                                                                           https://doi.org/10.5065/9tfd-2c03
#> 19                                                                                            https://doi.org/10.5065/d6bk19g8
#> 20                                                                                            https://doi.org/10.5065/d6st7mw3
#> 21                                                                    https://doi.org/10.5285/115d5e4ebf7148ec941423ec86fa9f26
#> 22                                                                    https://doi.org/10.5285/2a01faf75de64308b2bf4c7b43d393ef
#> 23                                                                    https://doi.org/10.5285/95aa41439d564756950f89921b6ef215
#> 24                                                                                          https://doi.org/10.7910/dvn/e3jj20
#> 25                                                                                           https://doi.org/10.7927/as2r-9p42
#> 26                                                                                      https://doi.org/10.1594/pangaea.852045
#> 27                                                                                      https://doi.org/10.1594/pangaea.866002
#> 28                                                                                 https://doi.org/10.5067/amsr-e/ae_mosno.002
#> 29                                          https://doi.org/10.5067/asdc/suborbital/acclip_tracegas_aircraftinsitu_wb57_data_1
#> 30                                                         https://doi.org/10.5067/asdc/suborbital/polaris_analysis_er2_data_1
#> 31                                                                                        https://doi.org/10.5067/dv7ix2dq681y
#> 32                                                      https://cmr.earthdata.nasa.gov/search/concepts/C1214590755-SCIOPS.html
#> 33                                                      https://cmr.earthdata.nasa.gov/search/concepts/C1214608226-SCIOPS.html
#> 34                                                      https://cmr.earthdata.nasa.gov/search/concepts/C1214608838-SCIOPS.html
#> 35                                                    https://cmr.earthdata.nasa.gov/search/concepts/C1220567870-USGS_LTA.html
#> 36                                                    https://cmr.earthdata.nasa.gov/search/concepts/C1273652159-GES_DISC.html
#> 37                                                    https://cmr.earthdata.nasa.gov/search/concepts/C1274625674-GES_DISC.html
#> 38                                                    https://cmr.earthdata.nasa.gov/search/concepts/C1933574580-GES_DISC.html
#> 39                                                   https://cmr.earthdata.nasa.gov/search/concepts/C2089383055-NOAA_NCEI.html
#> 40                                                   https://cmr.earthdata.nasa.gov/search/concepts/C2103581039-NOAA_NCEI.html
#> 41                                                   https://cmr.earthdata.nasa.gov/search/concepts/C2107093270-NOAA_NCEI.html
#> 42                                                   https://cmr.earthdata.nasa.gov/search/concepts/C2107093302-NOAA_NCEI.html
#> 43                                                   https://cmr.earthdata.nasa.gov/search/concepts/C2107094456-NOAA_NCEI.html
#> 44                                                         https://cmr.earthdata.nasa.gov/search/concepts/C2119689694-ESA.html
#> 45                                                  https://cmr.earthdata.nasa.gov/search/concepts/C2231553986-CEOS_EXTRA.html
#> 46                                                    https://cmr.earthdata.nasa.gov/search/concepts/C2264133295-GES_DISC.html
#> 47                                                    https://cmr.earthdata.nasa.gov/search/concepts/C2368308779-GES_DISC.html
#> 48                                                     https://cmr.earthdata.nasa.gov/search/concepts/C2491755858-POCLOUD.html
#> 49                                                        https://cmr.earthdata.nasa.gov/search/concepts/C2698128807-JAXA.html
#> 50                                                        https://cmr.earthdata.nasa.gov/search/concepts/C2698130103-JAXA.html
#> 51                                                        https://cmr.earthdata.nasa.gov/search/concepts/C2698130795-JAXA.html
#> 52                                                    https://cmr.earthdata.nasa.gov/search/concepts/C2837624947-GES_DISC.html
#> 53                                                    https://cmr.earthdata.nasa.gov/search/concepts/C2985145612-GES_DISC.html
#> 54                                                    https://cmr.earthdata.nasa.gov/search/concepts/C3113907977-GES_DISC.html
#> 55                                                     https://cmr.earthdata.nasa.gov/search/concepts/C3195527175-POCLOUD.html
#> 56                                                    https://cmr.earthdata.nasa.gov/search/concepts/C3628340445-GES_DISC.html
#> 57                                                                                       https://doi.org/10.5258/soton/wp00841
#> 58                                                                      https://doi.org/10.57746/eo.01gs73bkt358gfpy92y2qns5e9
#> 59       https://developers.google.com/earth-engine/datasets/catalog/COPERNICUS_MARINE_GLOBAL_ANALYSISFORECAST_BGC_001_028_CAR
#> 60                  https://developers.google.com/earth-engine/datasets/catalog/COPERNICUS_MARINE_INSITU_MULTI_4KM_RADAR_TOTAL
#> 61             https://developers.google.com/earth-engine/datasets/catalog/COPERNICUS_MARINE_OC_GLO_BGC_TRANSPARENCY_MULTI_4KM
#> 62                                       https://developers.google.com/earth-engine/datasets/catalog/COPERNICUS_S5P_NRTI_L3_CO
#> 63                              https://developers.google.com/earth-engine/datasets/catalog/CSP_ERGo_1_0_Global_SRTM_landforms
#> 64                                                  https://developers.google.com/earth-engine/datasets/catalog/ECMWF_CAMS_NRT
#> 65                                    https://developers.google.com/earth-engine/datasets/catalog/ECMWF_ERA5_LAND_MONTHLY_AGGR
#> 66                            https://developers.google.com/earth-engine/datasets/catalog/FAO_GAUL_SIMPLIFIED_500m_2025_level2
#> 67                                                  https://developers.google.com/earth-engine/datasets/catalog/FAO_SOFO_1_TPP
#> 68                                           https://developers.google.com/earth-engine/datasets/catalog/FAO_WAPOR_3_L1_AETI_D
#> 69                                 https://developers.google.com/earth-engine/datasets/catalog/GLOBAL_FLOOD_DB_MODIS_EVENTS_V1
#> 70                                      https://developers.google.com/earth-engine/datasets/catalog/JAXA_GCOM-C_L3_LAND_LAI_V2
#> 71                                      https://developers.google.com/earth-engine/datasets/catalog/JAXA_GCOM-C_L3_LAND_LST_V1
#> 72                                             https://developers.google.com/earth-engine/datasets/catalog/JRC_GSW1_4_Metadata
#> 73                                    https://developers.google.com/earth-engine/datasets/catalog/JRC_GSW1_4_MonthlyRecurrence
#> 74                             https://developers.google.com/earth-engine/datasets/catalog/LANDSAT_COMPOSITES_C02_T1_L2_ANNUAL
#> 75                                          https://developers.google.com/earth-engine/datasets/catalog/LANDSAT_LC08_C02_T2_L2
#> 76                                         https://developers.google.com/earth-engine/datasets/catalog/LANDSAT_LC08_C02_T2_TOA
#> 77                                          https://developers.google.com/earth-engine/datasets/catalog/LANDSAT_LE07_C02_T1_RT
#> 78                                             https://developers.google.com/earth-engine/datasets/catalog/LANDSAT_LM03_C02_T1
#> 79                                         https://developers.google.com/earth-engine/datasets/catalog/LANDSAT_LT05_C02_T1_TOA
#> 80                                 https://developers.google.com/earth-engine/datasets/catalog/LARSE_GEDI_GEDI04_A_002_MONTHLY
#> 81                                      https://developers.google.com/earth-engine/datasets/catalog/MERIT_Hydro_reduced_v1_0_1
#> 82                                          https://developers.google.com/earth-engine/datasets/catalog/MODIS_MOD09GA_006_NDVI
#> 83                                               https://developers.google.com/earth-engine/datasets/catalog/NOAA_GOES_17_FDCC
#> 84                                             https://developers.google.com/earth-engine/datasets/catalog/NOAA_GOES_17_MCMIPF
#> 85                                      https://developers.google.com/earth-engine/datasets/catalog/Tsinghua_FROM-GLC_GAIA_v10
#> 86                                       https://developers.google.com/earth-engine/datasets/catalog/UCSB-CHC_CHIRPS_V3_PENTAD
#> 87                                             https://developers.google.com/earth-engine/datasets/catalog/USGS_WBD_2017_HUC04
#> 88                                https://developers.google.com/earth-engine/datasets/catalog/WM_geoLab_geoBoundaries_600_ADM1
#> 89                                https://developers.google.com/earth-engine/datasets/catalog/WWF_HydroATLAS_v1_Basins_level09
#> 90                                https://developers.google.com/earth-engine/datasets/catalog/WWF_HydroSHEDS_v1_Basins_hybas_9
#> 91                                      https://developers.google.com/earth-engine/datasets/catalog/overture-maps_places_place
#> 92     https://developers.google.com/earth-engine/datasets/catalog/projects_global-wetland-watch_assets_results_multiannual_v1
#> 93  https://developers.google.com/earth-engine/datasets/catalog/projects_malariaatlasproject_assets_LST_Night_v061_1km_8-Daily
#> 94         https://developers.google.com/earth-engine/datasets/catalog/projects_malariaatlasproject_assets_TCW_v061_1km_Annual
#> 95                                                         https://planetarycomputer.microsoft.com/dataset/cil-gdpcir-cc-by-sa
#> 96                                                              https://planetarycomputer.microsoft.com/dataset/esa-worldcover
#> 97                                                                    https://planetarycomputer.microsoft.com/dataset/hls2-l30
#> 98                                            https://planetarycomputer.microsoft.com/dataset/sentinel-3-synergy-v10-l2-netcdf
#> 99                                                                 https://stac.dataspace.copernicus.eu/v1/collections/ccm-sar
#> 100                                https://stac.dataspace.copernicus.eu/v1/collections/clms_ndvi-lts_global_1km_10daily_v2_cog
#> 101                                                   https://stac.dataspace.copernicus.eu/v1/collections/modis-terra-mod15a2h
#> 102                                                      https://stac.dataspace.copernicus.eu/v1/collections/sentinel-1-slc-wv
#> 103                                                https://stac.dataspace.copernicus.eu/v1/collections/sentinel-3-sl-2-wst-nrt
#> 104                                             https://stac.dataspace.copernicus.eu/v1/collections/sentinel-3-sr-2-lan-si-nrt
#> 105                                             https://stac.dataspace.copernicus.eu/v1/collections/sentinel-5p-l1-ra-bd8-rpro
#> 106                                                https://stac.dataspace.copernicus.eu/v1/collections/sentinel-5p-l2-ch4-nrti
#> 107                                                                              https://doi.org/10.19038/sac/10/e06sct_l4_awv
#> 108                                                                                         https://doi.org/10.48670/moi-00047
#> 109                                                                                         https://doi.org/10.48670/moi-00305
#> 110                                                                                        https://doi.org/10.5270/esa-l8g67jw
#> 111                                                                     https://doi.org/10.57746/eo.01hnevxrz18ycr3danqcx0kgd3
#> 112                                                                     https://doi.org/10.57746/eo.01hnex39jt9gpdpegwwbkh4fzx
#> 113                                                                                         https://doi.org/10.71570/3yc7-7r92
#> 114                                                                                         https://doi.org/10.71570/79k4-x482
#> 115                                                                                         https://doi.org/10.71570/c01b-vk61
#> 116                                                                                         https://doi.org/10.71570/dwrd-pa18
#> 117                                                                                         https://doi.org/10.71570/gy4d-7390
#> 118                                                                                         https://doi.org/10.71570/zzg2-w779
#> 119                                                                                   https://fedeo.ceos.org/collections/10191
#> 120                                                                                   https://fedeo.ceos.org/collections/10263
#> 121                                                                                   https://fedeo.ceos.org/collections/10293
#> 122                                                                                   https://fedeo.ceos.org/collections/10392
#> 123                                                                                   https://fedeo.ceos.org/collections/10466
#> 124                                                                                   https://fedeo.ceos.org/collections/10541
#> 125                                                                                   https://fedeo.ceos.org/collections/10958
#> 126                                                                                   https://fedeo.ceos.org/collections/11100
#> 127                                                                                   https://fedeo.ceos.org/collections/11186
#> 128                                                                                   https://fedeo.ceos.org/collections/11192
#> 129                                                                                   https://fedeo.ceos.org/collections/11534
#> 130                                       https://api.hubocean.earth/api/stac/collections/5c19e0c9-3caa-474c-9c20-b956ff0ab32b
#> 131                                https://earthengine.openeo.org/v1.0/collections/CIESIN/GPWv411/GPW_National_Identifier_Grid
#> 132                              https://openeo.dataspace.copernicus.eu/openeo/1.2/collections/CLMS_GDMP_GLOBAL_1KM_10DAILY_V2
#> 133                   https://openeo.dataspace.copernicus.eu/openeo/1.2/collections/CLMS_LST_DAILY_CYCLE_GLOBAL_3KM_10DAILY_V3
#> 134                     https://openeo.dataspace.copernicus.eu/openeo/1.2/collections/CLMS_SCE_NORTHERNHEMISPHERE_1KM_DAILY_V1
#> 135                                    https://hda.data.destination-earth.eu/stac/v2/collections/EO.ESA.DAT.SENTINEL-2.MSI.L1C
#> 136                                          https://hda.data.destination-earth.eu/stac/v2/collections/EO.EUM.DAT.METOP.AMSUL1
#> 137                                        https://hda.data.destination-earth.eu/stac/v2/collections/EO.EUM.DAT.METOP.ASCSZR1B
#> 138                                                                 https://fedeo.ceos.org/collections/EO:EUM:DAT:METOP:OAS012
#> 139                                                                      https://fedeo.ceos.org/collections/FLEXTestL1Products
#> 140                                                          https://geoservice.dlr.de/eoc/ogc/stac/v1/collections/GSP_SCD_P1Y
#> 141                                                                    https://fedeo.ceos.org/collections/JAXAL2Validated_MAAP
#> 142                                                         https://earthengine.openeo.org/v1.0/collections/MODIS/061/MOD21A1D
#> 143                                                          https://earthengine.openeo.org/v1.0/collections/MODIS/061/MYD11A2
#> 144                                                          https://earthengine.openeo.org/v1.0/collections/MODIS/061/MYD13A1
#> 145                                                          https://earthengine.openeo.org/v1.0/collections/MODIS/061/MYD13A3
#> 146                                                       https://earthengine.openeo.org/v1.0/collections/MODIS/061/MYD17A3HGF
#> 147                                                    https://earthengine.openeo.org/v1.0/collections/NASA/VIIRS/002/VJ243MA3
#> 148                                                     https://earthengine.openeo.org/v1.0/collections/NASA/VIIRS/002/VNP09GA
#> 149                                                    https://earthengine.openeo.org/v1.0/collections/NASA/VIIRS/002/VNP21A1D
#> 150                                                    https://earthengine.openeo.org/v1.0/collections/NASA/VIIRS/002/VNP21A1N
#> 151                                                     https://earthengine.openeo.org/v1.0/collections/NOAA/CDR/VIIRS/NDVI/V1
#> 152                                                https://earthengine.openeo.org/v1.0/collections/NOAA/CFSV2/FOR6H_HARMONIZED
#> 153                                                    https://earthengine.openeo.org/v1.0/collections/NOAA/VIIRS/001/VNP43IA2
#> 154                                                     https://earthengine.openeo.org/v1.0/collections/NOAA/VIIRS/001/VNP46A1
#> 155                             https://earthengine.openeo.org/v1.0/collections/OpenLandMap/CLM/CLM_LST_MOD11A2-DAYNIGHT_M/v01
#> 156                            https://earthengine.openeo.org/v1.0/collections/OpenLandMap/CLM/CLM_PRECIPITATION_SM2RAIN_M/v01
#> 157                                                                   https://fedeo.ceos.org/collections/RapidEye.Full.archive
#> 158                                              https://openeo.dataspace.copernicus.eu/openeo/1.2/collections/SENTINEL3_SLSTR
#> 159                                            https://openeo.dataspace.copernicus.eu/openeo/1.2/collections/SENTINEL5P_L2_CH4
#> 160                                                                            https://fedeo.ceos.org/collections/Swarm.Mantle
#> 161                                                         https://openeo.vito.be/openeo/1.0/collections/TERRASCOPE_S2_CWC_V2
#> 162                                                   https://openeo.vito.be/openeo/1.0/collections/TERRASCOPE_S5P_L3_NO2EU_TY
#> 163                                                           https://earthengine.openeo.org/v1.0/collections/WORLDCLIM/V1/BIO
#> 164                                                        https://fedeo.ceos.org/collections/b0beb88af3b748b98afc4b35f77bebf8
#> 165                                                                       https://stac.geobon.org/collections/chelsa-clim-proj
#> 166                                       https://api.hubocean.earth/api/stac/collections/d0d0b53a-f598-46a3-a4c3-7c539f626956
#> 167                                                            https://stac.geobon.org/collections/earthenv_topography_derived
#> 168                                        https://catalog.weatherlayers.com/catalog/collections/ecmwf_aifs/medium_cloud_cover
#> 169                                   https://catalog.weatherlayers.com/catalog/collections/ecmwf_aifs/pressure_mean_sea_level
#> 170                                               https://catalog.weatherlayers.com/catalog/collections/ecmwf_aifs/wind_500hpa
#> 171                                      https://explorer.sandbox.dea.ga.gov.au/stac/collections/fc_percentile_albers_seasonal
#> 172                                                      https://catalog.weatherlayers.com/catalog/collections/gfs/wind_750hpa
#> 173                                                      https://catalog.weatherlayers.com/catalog/collections/gfs/wind_850hpa
#> 174                                                        https://catalog.weatherlayers.com/catalog/collections/gfswave/waves
#> 175                         https://paituli.csc.fi/geoserver/ogc/stac/v1/collections/hy_spectre_1_13_livestock_mass_at_paituli
#> 176                            https://paituli.csc.fi/geoserver/ogc/stac/v1/collections/hy_spectre_2_2_forest_trend_at_paituli
#> 177                                                     https://eod-catalog-svc-prod.astraea.earth/collections/maxar_open_data
#> 178                                https://catalog.weatherlayers.com/catalog/collections/meteofrance_arpege/medium_cloud_cover
#> 179                                                        https://stac.terrabyte.lrz.de/public/api/collections/modis-09gq-061
#> 180                                  https://earthengine.openeo.org/v1.0/collections/projects/ee-earth-timelapse/assets/annual
#> 181                                                       https://stac.earthgenome.org/collections/sentinel2-yearly-mosaics-v4
#> 182                                                                         https://api.stac.teledetection.fr/collections/srtm
#> 183                                                    https://stac.earthgenome.org/collections/ssl4eo_quarterly_embeddings_v7
#> 184                                                          https://eod-catalog-svc-prod.astraea.earth/collections/usgs_lidar
#> 185                                                  https://data.europa.eu/data/datasets/1f0c3214-c2ec-1206-aa3b-b149693eab4a
#> 186                                               https://data.europa.eu/data/datasets/9069d522-98d7-4f3d-ba22-00d7238d7d72~~1
#>                                                                    doi
#> 1                                               10.1594/pangaea.838234
#> 2                                               10.1594/pangaea.940876
#> 3                                               10.1594/pangaea.988633
#> 4                                            10.1594/wdcc/cmip5.ipimam
#> 5                                            10.1594/wdcc/cmip5.ngg3hi
#> 6                                            10.21944/era-interim_u10s
#> 7                                              10.26023/3t6h-j8s7-m80m
#> 8                                          10.26050/wdcc/ar6.c6cdcece1
#> 9                                          10.26050/wdcc/ar6.c6cmgigeg
#> 10                                         10.26050/wdcc/ar6.c6cmiccce
#> 11                                       10.26050/wdcc/ar6.c6cmnrcesam
#> 12                                      10.26050/wdcc/ar6.c6spccces119
#> 13                        10.2905/1ea967e5-bedc-4cf3-a0b0-3851742ee7e2
#> 14                                                 10.2905/jrc.0hhe4ag
#> 15                                                 10.2905/jrc.f810228
#> 16                                                 10.2905/jrc.nxwjpvg
#> 17                                                10.3334/ornldaac/807
#> 18                                                   10.5065/9tfd-2c03
#> 19                                                    10.5065/d6bk19g8
#> 20                                                    10.5065/d6st7mw3
#> 21                            10.5285/115d5e4ebf7148ec941423ec86fa9f26
#> 22                            10.5285/2a01faf75de64308b2bf4c7b43d393ef
#> 23                            10.5285/95aa41439d564756950f89921b6ef215
#> 24                                                  10.7910/dvn/e3jj20
#> 25                                                   10.7927/as2r-9p42
#> 26                                                                    
#> 27                                                                    
#> 28                                         10.5067/amsr-e/ae_mosno.002
#> 29  10.5067/asdc/suborbital/acclip_tracegas_aircraftinsitu_wb57_data_1
#> 30                 10.5067/asdc/suborbital/polaris_analysis_er2_data_1
#> 31                                                10.5067/dv7ix2dq681y
#> 32                                                                    
#> 33                                                                    
#> 34                                                                    
#> 35                                                                    
#> 36                                                                    
#> 37                                                                    
#> 38                                                                    
#> 39                                                                    
#> 40                                                                    
#> 41                                                                    
#> 42                                                                    
#> 43                                                                    
#> 44                                                                    
#> 45                                                                    
#> 46                                                                    
#> 47                                                                    
#> 48                                                                    
#> 49                                                                    
#> 50                                                                    
#> 51                                                                    
#> 52                                                                    
#> 53                                                                    
#> 54                                                                    
#> 55                                                                    
#> 56                                                                    
#> 57                                               10.5258/soton/wp00841
#> 58                              10.57746/eo.01gs73bkt358gfpy92y2qns5e9
#> 59                                                                    
#> 60                                                                    
#> 61                                                                    
#> 62                                                                    
#> 63                                                                    
#> 64                                                                    
#> 65                                                                    
#> 66                                                                    
#> 67                                                                    
#> 68                                                                    
#> 69                                                                    
#> 70                                                                    
#> 71                                                                    
#> 72                                                                    
#> 73                                                                    
#> 74                                                                    
#> 75                                                                    
#> 76                                                                    
#> 77                                                                    
#> 78                                                                    
#> 79                                                                    
#> 80                                                                    
#> 81                                                                    
#> 82                                                                    
#> 83                                                                    
#> 84                                                                    
#> 85                                                                    
#> 86                                                                    
#> 87                                                                    
#> 88                                                                    
#> 89                                                                    
#> 90                                                                    
#> 91                                                                    
#> 92                                                                    
#> 93                                                                    
#> 94                                                                    
#> 95                                                                    
#> 96                                                                    
#> 97                                                                    
#> 98                                                                    
#> 99                                                                    
#> 100                                                                   
#> 101                                                                   
#> 102                                                                   
#> 103                                                                   
#> 104                                                                   
#> 105                                                                   
#> 106                                                                   
#> 107                                      10.19038/sac/10/e06sct_l4_awv
#> 108                                                 10.48670/moi-00047
#> 109                                                 10.48670/moi-00305
#> 110                                                10.5270/esa-l8g67jw
#> 111                             10.57746/eo.01hnevxrz18ycr3danqcx0kgd3
#> 112                             10.57746/eo.01hnex39jt9gpdpegwwbkh4fzx
#> 113                                                 10.71570/3yc7-7r92
#> 114                                                 10.71570/79k4-x482
#> 115                                                 10.71570/c01b-vk61
#> 116                                                 10.71570/dwrd-pa18
#> 117                                                 10.71570/gy4d-7390
#> 118                                                 10.71570/zzg2-w779
#> 119                                                                   
#> 120                                                                   
#> 121                                                                   
#> 122                                                                   
#> 123                                                                   
#> 124                                                                   
#> 125                                                                   
#> 126                                                                   
#> 127                                                                   
#> 128                                                                   
#> 129                                                                   
#> 130                                                                   
#> 131                                                                   
#> 132                                                                   
#> 133                                                                   
#> 134                                                                   
#> 135                                                                   
#> 136                                                                   
#> 137                                                                   
#> 138                                                                   
#> 139                                                                   
#> 140                                                                   
#> 141                                                                   
#> 142                                                                   
#> 143                                                                   
#> 144                                                                   
#> 145                                                                   
#> 146                                                                   
#> 147                                                                   
#> 148                                                                   
#> 149                                                                   
#> 150                                                                   
#> 151                                                                   
#> 152                                                                   
#> 153                                                                   
#> 154                                                                   
#> 155                                                                   
#> 156                                                                   
#> 157                                                                   
#> 158                                                                   
#> 159                                                                   
#> 160                                                                   
#> 161                                                                   
#> 162                                                                   
#> 163                                                                   
#> 164                                                                   
#> 165                                                                   
#> 166                                                                   
#> 167                                                                   
#> 168                                                                   
#> 169                                                                   
#> 170                                                                   
#> 171                                                                   
#> 172                                                                   
#> 173                                                                   
#> 174                                                                   
#> 175                                                                   
#> 176                                                                   
#> 177                                                                   
#> 178                                                                   
#> 179                                                                   
#> 180                                                                   
#> 181                                                                   
#> 182                                                                   
#> 183                                                                   
#> 184                                                                   
#> 185                                                                   
#> 186                                                                   
#>                                                            member_dois
#> 1                                               10.1594/pangaea.838234
#> 2                                               10.1594/pangaea.940876
#> 3                                               10.1594/pangaea.988633
#> 4                                            10.1594/wdcc/cmip5.ipimam
#> 5                                            10.1594/wdcc/cmip5.ngg3hi
#> 6                                            10.21944/era-interim_u10s
#> 7                                              10.26023/3t6h-j8s7-m80m
#> 8                                          10.26050/wdcc/ar6.c6cdcece1
#> 9                                          10.26050/wdcc/ar6.c6cmgigeg
#> 10                                         10.26050/wdcc/ar6.c6cmiccce
#> 11                                       10.26050/wdcc/ar6.c6cmnrcesam
#> 12                                      10.26050/wdcc/ar6.c6spccces119
#> 13    10.2905/1ea967e5-bedc-4cf3-a0b0-3851742ee7e2;10.2905/jrc.7r7gn88
#> 14                                                 10.2905/jrc.0hhe4ag
#> 15                                                 10.2905/jrc.f810228
#> 16                                                 10.2905/jrc.nxwjpvg
#> 17                                                10.3334/ornldaac/807
#> 18                                                   10.5065/9tfd-2c03
#> 19                                                    10.5065/d6bk19g8
#> 20                                                    10.5065/d6st7mw3
#> 21                            10.5285/115d5e4ebf7148ec941423ec86fa9f26
#> 22                            10.5285/2a01faf75de64308b2bf4c7b43d393ef
#> 23                            10.5285/95aa41439d564756950f89921b6ef215
#> 24                                                  10.7910/dvn/e3jj20
#> 25                                10.7910/dvn/ccpjis;10.7927/as2r-9p42
#> 26                                                                    
#> 27                                                                    
#> 28                                         10.5067/amsr-e/ae_mosno.002
#> 29  10.5067/asdc/suborbital/acclip_tracegas_aircraftinsitu_wb57_data_1
#> 30                 10.5067/asdc/suborbital/polaris_analysis_er2_data_1
#> 31                                                10.5067/dv7ix2dq681y
#> 32                                                                    
#> 33                                                                    
#> 34                                                                    
#> 35                                                                    
#> 36                                                                    
#> 37                                                                    
#> 38                                                                    
#> 39                                                                    
#> 40                                                                    
#> 41                                                                    
#> 42                                                                    
#> 43                                                                    
#> 44                                                                    
#> 45                                                                    
#> 46                                                                    
#> 47                                                                    
#> 48                                                                    
#> 49                                                                    
#> 50                                                                    
#> 51                                                                    
#> 52                                                                    
#> 53                                                                    
#> 54                                                                    
#> 55                                                                    
#> 56                                                                    
#> 57                                               10.5258/soton/wp00841
#> 58                              10.57746/eo.01gs73bkt358gfpy92y2qns5e9
#> 59                                                                    
#> 60                                                                    
#> 61                                                                    
#> 62                                                                    
#> 63                                                                    
#> 64                                                                    
#> 65                                                                    
#> 66                                                                    
#> 67                                                                    
#> 68                                                                    
#> 69                                                                    
#> 70                                                                    
#> 71                                                                    
#> 72                                                                    
#> 73                                                                    
#> 74                                                                    
#> 75                                                                    
#> 76                                                                    
#> 77                                                                    
#> 78                                                                    
#> 79                                                                    
#> 80                                                                    
#> 81                                                                    
#> 82                                                                    
#> 83                                                                    
#> 84                                                                    
#> 85                                                                    
#> 86                                                                    
#> 87                                                                    
#> 88                                                                    
#> 89                                                                    
#> 90                                                                    
#> 91                                                                    
#> 92                                                                    
#> 93                                                                    
#> 94                                                                    
#> 95                                                                    
#> 96                                                                    
#> 97                                                                    
#> 98                                                                    
#> 99                                                                    
#> 100                                                                   
#> 101                                                                   
#> 102                                                                   
#> 103                                                                   
#> 104                                                                   
#> 105                                                                   
#> 106                                                                   
#> 107                                      10.19038/sac/10/e06sct_l4_awv
#> 108                                                 10.48670/moi-00047
#> 109                                                 10.48670/moi-00305
#> 110                                                10.5270/esa-l8g67jw
#> 111                             10.57746/eo.01hnevxrz18ycr3danqcx0kgd3
#> 112                             10.57746/eo.01hnex39jt9gpdpegwwbkh4fzx
#> 113                                                 10.71570/3yc7-7r92
#> 114                                                 10.71570/79k4-x482
#> 115                                                 10.71570/c01b-vk61
#> 116                                                 10.71570/dwrd-pa18
#> 117                                                 10.71570/gy4d-7390
#> 118                                                 10.71570/zzg2-w779
#> 119                                                                   
#> 120                                                                   
#> 121                                                                   
#> 122                                                                   
#> 123                                                                   
#> 124                                                                   
#> 125                                                                   
#> 126                                                                   
#> 127                                                                   
#> 128                                                                   
#> 129                                                                   
#> 130                                                                   
#> 131                                                                   
#> 132                                                                   
#> 133                                                                   
#> 134                                                                   
#> 135                                                                   
#> 136                                                                   
#> 137                                                                   
#> 138                                                                   
#> 139                                                                   
#> 140                                                                   
#> 141                                                                   
#> 142                                                                   
#> 143                                                                   
#> 144                                                                   
#> 145                                                                   
#> 146                                                                   
#> 147                                                                   
#> 148                                                                   
#> 149                                                                   
#> 150                                                                   
#> 151                                                                   
#> 152                                                                   
#> 153                                                                   
#> 154                                                                   
#> 155                                                                   
#> 156                                                                   
#> 157                                                                   
#> 158                                                                   
#> 159                                                                   
#> 160                                                                   
#> 161                                                                   
#> 162                                                                   
#> 163                                                                   
#> 164                                                                   
#> 165                                                                   
#> 166                                                                   
#> 167                                                                   
#> 168                                                                   
#> 169                                                                   
#> 170                                                                   
#> 171                                                                   
#> 172                                                                   
#> 173                                                                   
#> 174                                                                   
#> 175                                                                   
#> 176                                                                   
#> 177                                                                   
#> 178                                                                   
#> 179                                                                   
#> 180                                                                   
#> 181                                                                   
#> 182                                                                   
#> 183                                                                   
#> 184                                                                   
#> 185                                                                   
#> 186                                                                   
#>     n_records record_class      source_type                         sources
#> 1           1      dataset       repository                        datacite
#> 2           1      dataset       repository                        datacite
#> 3           1      dataset       repository                        datacite
#> 4           1      dataset       repository                        datacite
#> 5           1      dataset       repository                        datacite
#> 6           1      dataset       repository                        datacite
#> 7           1      dataset       repository                        datacite
#> 8           1      dataset       repository                        datacite
#> 9           1      dataset       repository                        datacite
#> 10          1      dataset       repository                        datacite
#> 11          1      dataset       repository                        datacite
#> 12          1      dataset       repository                        datacite
#> 13          2      dataset       repository                        datacite
#> 14          1      dataset       repository                        datacite
#> 15          1      dataset       repository                        datacite
#> 16          1      dataset       repository                        datacite
#> 17          2      dataset       repository                    datacite;cmr
#> 18          1      dataset       repository                        datacite
#> 19          1      dataset       repository                        datacite
#> 20          2      dataset       repository                    datacite;cmr
#> 21          1      dataset       repository                        datacite
#> 22          1      dataset       repository                        datacite
#> 23          1      dataset       repository                        datacite
#> 24          2      dataset       repository                    datacite;cmr
#> 25          3      dataset       repository                    datacite;cmr
#> 26        360       series       repository                        datacite
#> 27        122       series       repository                        datacite
#> 28          1      dataset agency catalogue                             cmr
#> 29          1      dataset agency catalogue                             cmr
#> 30          1      dataset agency catalogue                             cmr
#> 31          1      dataset agency catalogue                             cmr
#> 32          1      dataset agency catalogue                             cmr
#> 33          1      dataset agency catalogue                             cmr
#> 34          1      dataset agency catalogue                             cmr
#> 35          1      dataset agency catalogue                             cmr
#> 36          1      dataset agency catalogue                             cmr
#> 37          1      dataset agency catalogue                             cmr
#> 38          1      dataset agency catalogue                             cmr
#> 39          1      dataset agency catalogue                             cmr
#> 40          1      dataset agency catalogue                             cmr
#> 41          1      dataset agency catalogue                             cmr
#> 42          1      dataset agency catalogue                             cmr
#> 43          1      dataset agency catalogue                             cmr
#> 44          1      dataset agency catalogue                             cmr
#> 45          1      dataset agency catalogue                             cmr
#> 46          1      dataset agency catalogue                             cmr
#> 47          1      dataset agency catalogue                             cmr
#> 48          1      dataset agency catalogue                             cmr
#> 49          2      dataset agency catalogue                  cmr;stac_index
#> 50          2      dataset agency catalogue                  cmr;stac_index
#> 51          2      dataset agency catalogue                  cmr;stac_index
#> 52          1      dataset agency catalogue                             cmr
#> 53          1      dataset agency catalogue                             cmr
#> 54          1      dataset agency catalogue                             cmr
#> 55          1      dataset agency catalogue                             cmr
#> 56          1      dataset agency catalogue                             cmr
#> 57          2      dataset   cloud platform         earth_engine;stac_index
#> 58          9      dataset   cloud platform         earth_engine;stac_index
#> 59          2      dataset   cloud platform         earth_engine;stac_index
#> 60          1      dataset   cloud platform                    earth_engine
#> 61          2      dataset   cloud platform         earth_engine;stac_index
#> 62          2      dataset   cloud platform         earth_engine;stac_index
#> 63          1      dataset   cloud platform                    earth_engine
#> 64          2      dataset   cloud platform         earth_engine;stac_index
#> 65          2      dataset   cloud platform         earth_engine;stac_index
#> 66          1      dataset   cloud platform                    earth_engine
#> 67          2      dataset   cloud platform         earth_engine;stac_index
#> 68          2      dataset   cloud platform         earth_engine;stac_index
#> 69          2      dataset   cloud platform         earth_engine;stac_index
#> 70          1      dataset   cloud platform                    earth_engine
#> 71          4      dataset   cloud platform         earth_engine;stac_index
#> 72          2      dataset   cloud platform         earth_engine;stac_index
#> 73          2      dataset   cloud platform         earth_engine;stac_index
#> 74          2      dataset   cloud platform         earth_engine;stac_index
#> 75          2      dataset   cloud platform         earth_engine;stac_index
#> 76          2      dataset   cloud platform         earth_engine;stac_index
#> 77          2      dataset   cloud platform         earth_engine;stac_index
#> 78          2      dataset   cloud platform         earth_engine;stac_index
#> 79          2      dataset   cloud platform         earth_engine;stac_index
#> 80          2      dataset   cloud platform         earth_engine;stac_index
#> 81          2      dataset   cloud platform         earth_engine;stac_index
#> 82          1      dataset   cloud platform                    earth_engine
#> 83          2      dataset   cloud platform         earth_engine;stac_index
#> 84          2      dataset   cloud platform         earth_engine;stac_index
#> 85          2      dataset   cloud platform         earth_engine;stac_index
#> 86          2      dataset   cloud platform         earth_engine;stac_index
#> 87          1      dataset   cloud platform                    earth_engine
#> 88          1      dataset   cloud platform                    earth_engine
#> 89          1      dataset   cloud platform                    earth_engine
#> 90          1      dataset   cloud platform                    earth_engine
#> 91          1      dataset   cloud platform                    earth_engine
#> 92          2      dataset   cloud platform         earth_engine;stac_index
#> 93          2      dataset   cloud platform         earth_engine;stac_index
#> 94          2      dataset   cloud platform         earth_engine;stac_index
#> 95          1      dataset   cloud platform              planetary_computer
#> 96          1      dataset   cloud platform              planetary_computer
#> 97          1      dataset   cloud platform              planetary_computer
#> 98          1      dataset   cloud platform              planetary_computer
#> 99          1      dataset   cloud platform            copernicus_dataspace
#> 100         2      dataset   cloud platform copernicus_dataspace;stac_index
#> 101         1      dataset   cloud platform            copernicus_dataspace
#> 102         1      dataset   cloud platform            copernicus_dataspace
#> 103         1      dataset   cloud platform            copernicus_dataspace
#> 104         2      dataset   cloud platform copernicus_dataspace;stac_index
#> 105         1      dataset   cloud platform            copernicus_dataspace
#> 106         1      dataset   cloud platform            copernicus_dataspace
#> 107         1      dataset   cloud platform                      stac_index
#> 108         1      dataset   cloud platform                      stac_index
#> 109         1      dataset   cloud platform                      stac_index
#> 110         1      dataset   cloud platform                      stac_index
#> 111         1      dataset   cloud platform                      stac_index
#> 112         1      dataset   cloud platform                      stac_index
#> 113         1      dataset   cloud platform                      stac_index
#> 114         1      dataset   cloud platform                      stac_index
#> 115         1      dataset   cloud platform                      stac_index
#> 116         1      dataset   cloud platform                      stac_index
#> 117         1      dataset   cloud platform                      stac_index
#> 118         1      dataset   cloud platform                      stac_index
#> 119         1      dataset   cloud platform                      stac_index
#> 120         1      dataset   cloud platform                      stac_index
#> 121         1      dataset   cloud platform                      stac_index
#> 122         1      dataset   cloud platform                      stac_index
#> 123         1      dataset   cloud platform                      stac_index
#> 124         1      dataset   cloud platform                      stac_index
#> 125         1      dataset   cloud platform                      stac_index
#> 126         1      dataset   cloud platform                      stac_index
#> 127         1      dataset   cloud platform                      stac_index
#> 128         1      dataset   cloud platform                      stac_index
#> 129         1      dataset   cloud platform                      stac_index
#> 130         1      dataset   cloud platform                      stac_index
#> 131         1      dataset   cloud platform                      stac_index
#> 132         1      dataset   cloud platform                      stac_index
#> 133         1      dataset   cloud platform                      stac_index
#> 134         1      dataset   cloud platform                      stac_index
#> 135         1      dataset   cloud platform                      stac_index
#> 136         1      dataset   cloud platform                      stac_index
#> 137         1      dataset   cloud platform                      stac_index
#> 138         1      dataset   cloud platform                      stac_index
#> 139         1      dataset   cloud platform                      stac_index
#> 140         1      dataset   cloud platform                      stac_index
#> 141         1      dataset   cloud platform                      stac_index
#> 142         1      dataset   cloud platform                      stac_index
#> 143         1      dataset   cloud platform                      stac_index
#> 144         1      dataset   cloud platform                      stac_index
#> 145         1      dataset   cloud platform                      stac_index
#> 146         1      dataset   cloud platform                      stac_index
#> 147         1      dataset   cloud platform                      stac_index
#> 148         1      dataset   cloud platform                      stac_index
#> 149         1      dataset   cloud platform                      stac_index
#> 150         1      dataset   cloud platform                      stac_index
#> 151         1      dataset   cloud platform                      stac_index
#> 152         1      dataset   cloud platform                      stac_index
#> 153         1      dataset   cloud platform                      stac_index
#> 154         1      dataset   cloud platform                      stac_index
#> 155         1      dataset   cloud platform                      stac_index
#> 156         1      dataset   cloud platform                      stac_index
#> 157         1      dataset   cloud platform                      stac_index
#> 158         1      dataset   cloud platform                      stac_index
#> 159         1      dataset   cloud platform                      stac_index
#> 160         1      dataset   cloud platform                      stac_index
#> 161         1      dataset   cloud platform                      stac_index
#> 162         1      dataset   cloud platform                      stac_index
#> 163         1      dataset   cloud platform                      stac_index
#> 164         1      dataset   cloud platform                      stac_index
#> 165         1      dataset   cloud platform                      stac_index
#> 166         1      dataset   cloud platform                      stac_index
#> 167         1      dataset   cloud platform                      stac_index
#> 168         1      dataset   cloud platform                      stac_index
#> 169         1      dataset   cloud platform                      stac_index
#> 170         1      dataset   cloud platform                      stac_index
#> 171         1      dataset   cloud platform                      stac_index
#> 172         1      dataset   cloud platform                      stac_index
#> 173         1      dataset   cloud platform                      stac_index
#> 174         1      dataset   cloud platform                      stac_index
#> 175         1      dataset   cloud platform                      stac_index
#> 176         1      dataset   cloud platform                      stac_index
#> 177         1      dataset   cloud platform                      stac_index
#> 178         1      dataset   cloud platform                      stac_index
#> 179         1      dataset   cloud platform                      stac_index
#> 180         1      dataset   cloud platform                      stac_index
#> 181         1      dataset   cloud platform                      stac_index
#> 182         1      dataset   cloud platform                      stac_index
#> 183         1      dataset   cloud platform                      stac_index
#> 184         1      dataset   cloud platform                      stac_index
#> 185       229       series      data portal                  data_europa_eu
#> 186        15       series      data portal                  data_europa_eu
#>                                                  host
#> 1                                             PANGAEA
#> 2                                             PANGAEA
#> 3                                             PANGAEA
#> 4        World Data Center for Climate (WDCC) at DKRZ
#> 5        World Data Center for Climate (WDCC) at DKRZ
#> 6   Royal Netherlands Meteorological Institute (KNMI)
#> 7                     NCAR Earth Observing Laboratory
#> 8        World Data Center for Climate (WDCC) at DKRZ
#> 9        World Data Center for Climate (WDCC) at DKRZ
#> 10       World Data Center for Climate (WDCC) at DKRZ
#> 11       World Data Center for Climate (WDCC) at DKRZ
#> 12       World Data Center for Climate (WDCC) at DKRZ
#> 13   European Commission, Joint Research Centre (JRC)
#> 14         European Commission, Joint Research Centre
#> 15         European Commission, Joint Research Centre
#> 16         European Commission, Joint Research Centre
#> 17                                          ORNL DAAC
#> 18       NSF National Center for Atmospheric Research
#> 19             UCAR/NCAR - Earth Observing Laboratory
#> 20       NSF National Center for Atmospheric Research
#> 21                    NERC Environmental Data Service
#> 22                    NERC Environmental Data Service
#> 23                    NERC Environmental Data Service
#> 24                                  Harvard Dataverse
#> 25                                        NASA EOSDIS
#> 26                                            PANGAEA
#> 27                                            PANGAEA
#> 28                    NASA Common Metadata Repository
#> 29                    NASA Common Metadata Repository
#> 30                    NASA Common Metadata Repository
#> 31                    NASA Common Metadata Repository
#> 32                    NASA Common Metadata Repository
#> 33                    NASA Common Metadata Repository
#> 34                    NASA Common Metadata Repository
#> 35                    NASA Common Metadata Repository
#> 36                    NASA Common Metadata Repository
#> 37                    NASA Common Metadata Repository
#> 38                    NASA Common Metadata Repository
#> 39                    NASA Common Metadata Repository
#> 40                    NASA Common Metadata Repository
#> 41                    NASA Common Metadata Repository
#> 42                    NASA Common Metadata Repository
#> 43                    NASA Common Metadata Repository
#> 44                    NASA Common Metadata Repository
#> 45                    NASA Common Metadata Repository
#> 46                    NASA Common Metadata Repository
#> 47                    NASA Common Metadata Repository
#> 48                    NASA Common Metadata Repository
#> 49                    NASA Common Metadata Repository
#> 50                    NASA Common Metadata Repository
#> 51                    NASA Common Metadata Repository
#> 52                    NASA Common Metadata Repository
#> 53                    NASA Common Metadata Repository
#> 54                    NASA Common Metadata Repository
#> 55                    NASA Common Metadata Repository
#> 56                    NASA Common Metadata Repository
#> 57                                Google Earth Engine
#> 58                                Google Earth Engine
#> 59                                Google Earth Engine
#> 60                                Google Earth Engine
#> 61                                Google Earth Engine
#> 62                                Google Earth Engine
#> 63                                Google Earth Engine
#> 64                                Google Earth Engine
#> 65                                Google Earth Engine
#> 66                                Google Earth Engine
#> 67                                Google Earth Engine
#> 68                                Google Earth Engine
#> 69                                Google Earth Engine
#> 70                                Google Earth Engine
#> 71                                Google Earth Engine
#> 72                                Google Earth Engine
#> 73                                Google Earth Engine
#> 74                                Google Earth Engine
#> 75                                Google Earth Engine
#> 76                                Google Earth Engine
#> 77                                Google Earth Engine
#> 78                                Google Earth Engine
#> 79                                Google Earth Engine
#> 80                                Google Earth Engine
#> 81                                Google Earth Engine
#> 82                                Google Earth Engine
#> 83                                Google Earth Engine
#> 84                                Google Earth Engine
#> 85                                Google Earth Engine
#> 86                                Google Earth Engine
#> 87                                Google Earth Engine
#> 88                                Google Earth Engine
#> 89                                Google Earth Engine
#> 90                                Google Earth Engine
#> 91                                Google Earth Engine
#> 92                                Google Earth Engine
#> 93                                Google Earth Engine
#> 94                                Google Earth Engine
#> 95                       Microsoft Planetary Computer
#> 96                       Microsoft Planetary Computer
#> 97                       Microsoft Planetary Computer
#> 98                       Microsoft Planetary Computer
#> 99                    Copernicus Data Space Ecosystem
#> 100                   Copernicus Data Space Ecosystem
#> 101                   Copernicus Data Space Ecosystem
#> 102                   Copernicus Data Space Ecosystem
#> 103                   Copernicus Data Space Ecosystem
#> 104                   Copernicus Data Space Ecosystem
#> 105                   Copernicus Data Space Ecosystem
#> 106                   Copernicus Data Space Ecosystem
#> 107                               FedEO Clearinghouse
#> 108            Destination Earth Data Lake (DEDL) API
#> 109            Destination Earth Data Lake (DEDL) API
#> 110                               FedEO Clearinghouse
#> 111                               FedEO Clearinghouse
#> 112                               FedEO Clearinghouse
#> 113                               FedEO Clearinghouse
#> 114                                        Terrascope
#> 115                                        Terrascope
#> 116                               FedEO Clearinghouse
#> 117                               FedEO Clearinghouse
#> 118                               FedEO Clearinghouse
#> 119                               FedEO Clearinghouse
#> 120                               FedEO Clearinghouse
#> 121                               FedEO Clearinghouse
#> 122                               FedEO Clearinghouse
#> 123                               FedEO Clearinghouse
#> 124                               FedEO Clearinghouse
#> 125                               FedEO Clearinghouse
#> 126                               FedEO Clearinghouse
#> 127                               FedEO Clearinghouse
#> 128                               FedEO Clearinghouse
#> 129                               FedEO Clearinghouse
#> 130           HUB Ocean´s Ocean Data Platform Catalog
#> 131                      Google Earth Engine (openEO)
#> 132          Copernicus Data Space Ecosystem (openEO)
#> 133          Copernicus Data Space Ecosystem (openEO)
#> 134          Copernicus Data Space Ecosystem (openEO)
#> 135            Destination Earth Data Lake (DEDL) API
#> 136            Destination Earth Data Lake (DEDL) API
#> 137            Destination Earth Data Lake (DEDL) API
#> 138                               FedEO Clearinghouse
#> 139                               FedEO Clearinghouse
#> 140                           EOC EO Products Service
#> 141                               FedEO Clearinghouse
#> 142                      Google Earth Engine (openEO)
#> 143                      Google Earth Engine (openEO)
#> 144                      Google Earth Engine (openEO)
#> 145                      Google Earth Engine (openEO)
#> 146                      Google Earth Engine (openEO)
#> 147                      Google Earth Engine (openEO)
#> 148                      Google Earth Engine (openEO)
#> 149                      Google Earth Engine (openEO)
#> 150                      Google Earth Engine (openEO)
#> 151                      Google Earth Engine (openEO)
#> 152                      Google Earth Engine (openEO)
#> 153                      Google Earth Engine (openEO)
#> 154                      Google Earth Engine (openEO)
#> 155                      Google Earth Engine (openEO)
#> 156                      Google Earth Engine (openEO)
#> 157                               FedEO Clearinghouse
#> 158          Copernicus Data Space Ecosystem (openEO)
#> 159          Copernicus Data Space Ecosystem (openEO)
#> 160                               FedEO Clearinghouse
#> 161                                     VITO (openEO)
#> 162                                     VITO (openEO)
#> 163                      Google Earth Engine (openEO)
#> 164                               FedEO Clearinghouse
#> 165                                 BON in a Box STAC
#> 166           HUB Ocean´s Ocean Data Platform Catalog
#> 167                                 BON in a Box STAC
#> 168                                     WeatherLayers
#> 169                                     WeatherLayers
#> 170                                     WeatherLayers
#> 171                           Digital Earth Australia
#> 172                                     WeatherLayers
#> 173                                     WeatherLayers
#> 174                                     WeatherLayers
#> 175                            Paituli STAC (Finland)
#> 176                            Paituli STAC (Finland)
#> 177                            Astraea Earth OnDemand
#> 178                                     WeatherLayers
#> 179                          terrabyte STAC API (DLR)
#> 180                      Google Earth Engine (openEO)
#> 181     Earth Genome: Sentinel-2 L2A Temporal Mosaics
#> 182                                      MTD STAC API
#> 183     Earth Genome: Sentinel-2 L2A Temporal Mosaics
#> 184                            Astraea Earth OnDemand
#> 185                                    data.europa.eu
#> 186                                    data.europa.eu
#>                      also_listed_in
#> 1                                  
#> 2                                  
#> 3                                  
#> 4                                  
#> 5                                  
#> 6                                  
#> 7                                  
#> 8                                  
#> 9                                  
#> 10                                 
#> 11                                 
#> 12                                 
#> 13                                 
#> 14                                 
#> 15                                 
#> 16                                 
#> 17  NASA Common Metadata Repository
#> 18                                 
#> 19                                 
#> 20  NASA Common Metadata Repository
#> 21                                 
#> 22                                 
#> 23                                 
#> 24  NASA Common Metadata Repository
#> 25  NASA Common Metadata Repository
#> 26                                 
#> 27                                 
#> 28                                 
#> 29                                 
#> 30                                 
#> 31                                 
#> 32                                 
#> 33                                 
#> 34                                 
#> 35                                 
#> 36                                 
#> 37                                 
#> 38                                 
#> 39                                 
#> 40                                 
#> 41                                 
#> 42                                 
#> 43                                 
#> 44                                 
#> 45                                 
#> 46                                 
#> 47                                 
#> 48                                 
#> 49              FedEO Clearinghouse
#> 50              FedEO Clearinghouse
#> 51              FedEO Clearinghouse
#> 52                                 
#> 53                                 
#> 54                                 
#> 55                                 
#> 56                                 
#> 57     Google Earth Engine (openEO)
#> 58     Google Earth Engine (openEO)
#> 59     Google Earth Engine (openEO)
#> 60                                 
#> 61     Google Earth Engine (openEO)
#> 62     Google Earth Engine (openEO)
#> 63                                 
#> 64     Google Earth Engine (openEO)
#> 65     Google Earth Engine (openEO)
#> 66                                 
#> 67     Google Earth Engine (openEO)
#> 68     Google Earth Engine (openEO)
#> 69     Google Earth Engine (openEO)
#> 70                                 
#> 71     Google Earth Engine (openEO)
#> 72     Google Earth Engine (openEO)
#> 73     Google Earth Engine (openEO)
#> 74     Google Earth Engine (openEO)
#> 75     Google Earth Engine (openEO)
#> 76     Google Earth Engine (openEO)
#> 77     Google Earth Engine (openEO)
#> 78     Google Earth Engine (openEO)
#> 79     Google Earth Engine (openEO)
#> 80     Google Earth Engine (openEO)
#> 81     Google Earth Engine (openEO)
#> 82                                 
#> 83     Google Earth Engine (openEO)
#> 84     Google Earth Engine (openEO)
#> 85     Google Earth Engine (openEO)
#> 86     Google Earth Engine (openEO)
#> 87                                 
#> 88                                 
#> 89                                 
#> 90                                 
#> 91                                 
#> 92     Google Earth Engine (openEO)
#> 93     Google Earth Engine (openEO)
#> 94     Google Earth Engine (openEO)
#> 95                                 
#> 96                                 
#> 97                                 
#> 98                                 
#> 99                                 
#> 100             FedEO Clearinghouse
#> 101                                
#> 102                                
#> 103                                
#> 104             FedEO Clearinghouse
#> 105                                
#> 106                                
#> 107                                
#> 108                                
#> 109                                
#> 110                                
#> 111                                
#> 112                                
#> 113                                
#> 114                                
#> 115                                
#> 116                                
#> 117                                
#> 118                                
#> 119                                
#> 120                                
#> 121                                
#> 122                                
#> 123                                
#> 124                                
#> 125                                
#> 126                                
#> 127                                
#> 128                                
#> 129                                
#> 130                                
#> 131                                
#> 132                                
#> 133                                
#> 134                                
#> 135                                
#> 136                                
#> 137                                
#> 138                                
#> 139                                
#> 140                                
#> 141                                
#> 142                                
#> 143                                
#> 144                                
#> 145                                
#> 146                                
#> 147                                
#> 148                                
#> 149                                
#> 150                                
#> 151                                
#> 152                                
#> 153                                
#> 154                                
#> 155                                
#> 156                                
#> 157                                
#> 158                                
#> 159                                
#> 160                                
#> 161                                
#> 162                                
#> 163                                
#> 164                                
#> 165                                
#> 166                                
#> 167                                
#> 168                                
#> 169                                
#> 170                                
#> 171                                
#> 172                                
#> 173                                
#> 174                                
#> 175                                
#> 176                                
#> 177                                
#> 178                                
#> 179                                
#> 180                                
#> 181                                
#> 182                                
#> 183                                
#> 184                                
#> 185                                
#> 186                                
#>                                                                                           publisher
#> 1                                                                                           PANGAEA
#> 2                                                                                           PANGAEA
#> 3                                                                                           PANGAEA
#> 4                                                      World Data Center for Climate (WDCC) at DKRZ
#> 5                                                      World Data Center for Climate (WDCC) at DKRZ
#> 6                                                 Royal Netherlands Meteorological Institute (KNMI)
#> 7                                                               NSF NCAR Earth Observing Laboratory
#> 8                                                      World Data Center for Climate (WDCC) at DKRZ
#> 9                                                      World Data Center for Climate (WDCC) at DKRZ
#> 10                                                     World Data Center for Climate (WDCC) at DKRZ
#> 11                                                     World Data Center for Climate (WDCC) at DKRZ
#> 12                                                     World Data Center for Climate (WDCC) at DKRZ
#> 13                                                 European Commission, Joint Research Centre (JRC)
#> 14                                                       European Commission, Joint Research Centre
#> 15                                                       European Commission, Joint Research Centre
#> 16                                                       European Commission, Joint Research Centre
#> 17                                                           ORNL Distributed Active Archive Center
#> 18                                                     NSF National Center for Atmospheric Research
#> 19                                                           UCAR/NCAR - Earth Observing Laboratory
#> 20                                                     NSF National Center for Atmospheric Research
#> 21                                                  NERC EDS Centre for Environmental Data Analysis
#> 22                                                  NERC EDS Centre for Environmental Data Analysis
#> 23                                                  NERC EDS Centre for Environmental Data Analysis
#> 24                                                                                Harvard Dataverse
#> 25                           Palisades, NY: NASA Socioeconomic Data and Applications Center (SEDAC)
#> 26                                                                                          PANGAEA
#> 27                                                                                          PANGAEA
#> 28                                                                                  NASA NSIDC DAAC
#> 29                                                                                NASA/LARC/SD/ASDC
#> 30                                                                                NASA/LARC/SD/ASDC
#> 31                                                                                  NASA NSIDC DAAC
#> 32                                                                                     UK/NCAS/BADC
#> 33                                                                                          JP/JODC
#> 34                                                                                      DE/FIH/GRDC
#> 35                                                                                    DOI/USGS/EROS
#> 36                                                                   NASA/GSFC/SED/ESD/TISL/GESDISC
#> 37                                                                   NASA/GSFC/SED/ESD/TISL/GESDISC
#> 38                                                                   NASA/GSFC/SED/ESD/TISL/GESDISC
#> 39                                              NOAA National Centers for Environmental Information
#> 40                                                                             DOC/NOAA/NESDIS/NCEI
#> 41                                                                             DOC/NOAA/NESDIS/NCEI
#> 42                                                                             DOC/NOAA/NESDIS/NCEI
#> 43                                                                             DOC/NOAA/NESDIS/NCEI
#> 44                                                                                        ESA/ESRIN
#> 45                                                                                 DOI/USGS/GD/GCRP
#> 46                                                                   NASA/GSFC/SED/ESD/TISL/GESDISC
#> 47                                                                   NASA/GSFC/SED/ESD/TISL/GESDISC
#> 48                                                                                  NASA/JPL/PODAAC
#> 49                                                                                     JP/JAXA/SAOC
#> 50                                                                                     JP/JAXA/SAOC
#> 51                                                                                     JP/JAXA/SAOC
#> 52                                                                   NASA/GSFC/SED/ESD/TISL/GESDISC
#> 53                                                                   NASA/GSFC/SED/ESD/TISL/GESDISC
#> 54                                                                   NASA/GSFC/SED/ESD/TISL/GESDISC
#> 55                                                                                  NASA/JPL/PODAAC
#> 56                                                                   NASA/GSFC/SED/ESD/TISL/GESDISC
#> 57                                                                                         WorldPop
#> 58                                                           JAXA Earth Observation Research Center
#> 59                                                                                       Copernicus
#> 60                                                                                       Copernicus
#> 61                                                                                       Copernicus
#> 62                                                                    European Union/ESA/Copernicus
#> 63                                                                    Conservation Science Partners
#> 64                                       European Centre for Medium-Range Weather Forecasts (ECMWF)
#> 65                                     Monthly Aggregates: Google and Copernicus Climate Data Store
#> 66                                                                                           FAO UN
#> 67                                                        FAO Forestry Division (TPP 500m cropland)
#> 68                                                                                           FAO UN
#> 69                                        Cloud to Street (C2S) / Dartmouth Flood Observatory (DFO)
#> 70                                                         Global Change Observation Mission (GCOM)
#> 71                                                         Global Change Observation Mission (GCOM)
#> 72                                                                                  EC JRC / Google
#> 73                                                                                  EC JRC / Google
#> 74                                                                                           Google
#> 75                                                                                             USGS
#> 76                                                                                      USGS/Google
#> 77                                                                                             USGS
#> 78                                                                                             USGS
#> 79                                                                                      USGS/Google
#> 80  Rasterization: Google and USFS Laboratory for Applications of Remote Sensing in Ecology (LARSE)
#> 81                                                               Dai Yamazaki (University of Tokyo)
#> 82                                                                                           Google
#> 83                                                                                             NOAA
#> 84                                                                                             NOAA
#> 85                                                                              Tsinghua University
#> 86                                                                                         UCSB/CHC
#> 87                                                                  United States Geological Survey
#> 88                                                                          William and Mary geoLab
#> 89                                                                                              WWF
#> 90                                                                                              WWF
#> 91                                                                         Overture Maps Foundation
#> 92                                                                             Global Wetland Watch
#> 93                                                                        The Malaria Atlas Project
#> 94                                                                        The Malaria Atlas Project
#> 95                                                                               Climate Impact Lab
#> 96                                                                                              ESA
#> 97                                                                                          LP DAAC
#> 98                                                                                              ESA
#> 99                                                                                              ESA
#> 100                                                                                      CloudFerro
#> 101                                                                 Copernicus Data Space Ecosystem
#> 102                                                                                             ESA
#> 103                                                                                        EUMETSAT
#> 104                                                                                             ESA
#> 105                                                                                             ESA
#> 106                                                                                             ESA
#> 107                                                                                 MOSDAC-SAC-ISRO
#> 108                                                              Mercator Ocean International (MOi)
#> 109                                                              Mercator Ocean International (MOi)
#> 110                                                                                       ESA/ESRIN
#> 111                                                                                    JP/JAXA/SAOC
#> 112                                                                                    JP/JAXA/SAOC
#> 113                                                                                             ESA
#> 114                                                                                             ESA
#> 115                                                                                             ESA
#> 116                                                                                             ESA
#> 117                                                                     European Space Agency (ESA)
#> 118                                                                                             ESA
#> 119                                                                                        EUMETSAT
#> 120                                                                                       ESA/ESRIN
#> 121                                                                            DOC/NOAA/NESDIS/NCEI
#> 122                                                                                        EUMETSAT
#> 123                                                                                        DOI/USGS
#> 124                                                                                         FR/CNES
#> 125                                                                                        EUMETSAT
#> 126                                                                                        EUMETSAT
#> 127                                                                                        EUMETSAT
#> 128                                                                                        EUMETSAT
#> 129                                                                            DOC/NOAA/NESDIS/NCEI
#> 130                                                    Gevorgian, Sandwell, Yu, Kim & Wessel (2023)
#> 131                                                                    Google Earth Engine (openEO)
#> 132                                                                                      CloudFerro
#> 133                                                                                      CloudFerro
#> 134                                                                                      CloudFerro
#> 135                                                                     European Space Agency (ESA)
#> 136              European Organisation for the Exploitation of Meteorological Satellites (EUMETSAT)
#> 137              European Organisation for the Exploitation of Meteorological Satellites (EUMETSAT)
#> 138                                                                                 EUMETSAT/OSISAF
#> 139                                                                                       ESA/ESRIN
#> 140                                                                              DLR/EOC Geoservice
#> 141                                                                                       ESA/ESRIN
#> 142                                                                    Google Earth Engine (openEO)
#> 143                                                                    Google Earth Engine (openEO)
#> 144                                                                    Google Earth Engine (openEO)
#> 145                                                                    Google Earth Engine (openEO)
#> 146                                                                    Google Earth Engine (openEO)
#> 147                                                                    Google Earth Engine (openEO)
#> 148                                                                    Google Earth Engine (openEO)
#> 149                                                                    Google Earth Engine (openEO)
#> 150                                                                    Google Earth Engine (openEO)
#> 151                                                                    Google Earth Engine (openEO)
#> 152                                                                    Google Earth Engine (openEO)
#> 153                                                                    Google Earth Engine (openEO)
#> 154                                                                    Google Earth Engine (openEO)
#> 155                                                                    Google Earth Engine (openEO)
#> 156                                                                    Google Earth Engine (openEO)
#> 157                                                                                       ESA/ESRIN
#> 158                                                        Copernicus Data Space Ecosystem (openEO)
#> 159                                                        Copernicus Data Space Ecosystem (openEO)
#> 160                                                                                       ESA/ESRIN
#> 161                                                                                             ESA
#> 162                                                                                             ESA
#> 163                                                                    Google Earth Engine (openEO)
#> 164                                                                                            CEDA
#> 165                                                                               BON in a Box STAC
#> 166                                                                          World Wildlife Fund US
#> 167                                                                               BON in a Box STAC
#> 168                                                                                           ECMWF
#> 169                                                                                           ECMWF
#> 170                                                                                           ECMWF
#> 171                                                                         Digital Earth Australia
#> 172                                                                                      NOAA / GFS
#> 173                                                                                      NOAA / GFS
#> 174                                                                                 NOAA / GFS Wave
#> 175                                                                  University of Helsinki, Luomus
#> 176                                                                  University of Helsinki, Luomus
#> 177                                                                                           Maxar
#> 178                                                                           Météo-France / ARPEGE
#> 179                                                            NASA LP DAAC at the USGS EROS Center
#> 180                                                                    Google Earth Engine (openEO)
#> 181                                                   Earth Genome: Sentinel-2 L2A Temporal Mosaics
#> 182                                                                                    MTD STAC API
#> 183                                                                                     EarthGenome
#> 184                                                                          Astraea Earth OnDemand
#> 185                                                                                Gemeinde Künzell
#> 186                                       Landesbetrieb Geoinformation und Vermessung (LGV) Hamburg
#>                                            client year
#> 1                              pangaea.repository 2014
#> 2                              pangaea.repository 2022
#> 3                              pangaea.repository 2026
#> 4                                       dkrz.wdcc 2016
#> 5                                       dkrz.wdcc 2014
#> 6                                      delft.knmi 2018
#> 7                                        ucar.eol 2012
#> 8                                       dkrz.wdcc 2023
#> 9                                       dkrz.wdcc 2023
#> 10                                      dkrz.wdcc 2023
#> 11                                      dkrz.wdcc 2023
#> 12                                      dkrz.wdcc 2023
#> 13                                     europ.data 2025
#> 14                                     europ.data 2026
#> 15                                     europ.data 2026
#> 16                                     europ.data 2026
#> 17                                     esdis.ornl 2005
#> 18                                      ucar.ucar 1992
#> 19                                       cdl.ucsb 2012
#> 20                                      ucar.ucar 2005
#> 21                                        bl.nerc 2024
#> 22                                        bl.nerc 2025
#> 23                                        bl.nerc 2024
#> 24                                gdcc.harvard-dv 2026
#> 25                                   esdis.eosdis 2024
#> 26                             pangaea.repository 2016
#> 27                             pangaea.repository 2016
#> 28                                     NSIDC_CPRD   NA
#> 29                                     LARC_CLOUD   NA
#> 30                                     LARC_CLOUD   NA
#> 31                                     NSIDC_CPRD   NA
#> 32                                         SCIOPS   NA
#> 33                                         SCIOPS   NA
#> 34                                         SCIOPS   NA
#> 35                                       USGS_LTA   NA
#> 36                                       GES_DISC   NA
#> 37                                       GES_DISC   NA
#> 38                                       GES_DISC   NA
#> 39                                      NOAA_NCEI   NA
#> 40                                      NOAA_NCEI   NA
#> 41                                      NOAA_NCEI   NA
#> 42                                      NOAA_NCEI   NA
#> 43                                      NOAA_NCEI   NA
#> 44                                            ESA   NA
#> 45                                     CEOS_EXTRA   NA
#> 46                                       GES_DISC   NA
#> 47                                       GES_DISC   NA
#> 48                                        POCLOUD   NA
#> 49                                           JAXA   NA
#> 50                                           JAXA   NA
#> 51                                           JAXA   NA
#> 52                                       GES_DISC   NA
#> 53                                       GES_DISC   NA
#> 54                                       GES_DISC   NA
#> 55                                        POCLOUD   NA
#> 56                                       GES_DISC   NA
#> 57                            Google Earth Engine   NA
#> 58                            Google Earth Engine   NA
#> 59                            Google Earth Engine   NA
#> 60                            Google Earth Engine   NA
#> 61                            Google Earth Engine   NA
#> 62                            Google Earth Engine   NA
#> 63                            Google Earth Engine   NA
#> 64                            Google Earth Engine   NA
#> 65                            Google Earth Engine   NA
#> 66                            Google Earth Engine   NA
#> 67                            Google Earth Engine   NA
#> 68                            Google Earth Engine   NA
#> 69                            Google Earth Engine   NA
#> 70                            Google Earth Engine   NA
#> 71                            Google Earth Engine   NA
#> 72                            Google Earth Engine   NA
#> 73                            Google Earth Engine   NA
#> 74                            Google Earth Engine   NA
#> 75                            Google Earth Engine   NA
#> 76                            Google Earth Engine   NA
#> 77                            Google Earth Engine   NA
#> 78                            Google Earth Engine   NA
#> 79                            Google Earth Engine   NA
#> 80                            Google Earth Engine   NA
#> 81                            Google Earth Engine   NA
#> 82                            Google Earth Engine   NA
#> 83                            Google Earth Engine   NA
#> 84                            Google Earth Engine   NA
#> 85                            Google Earth Engine   NA
#> 86                            Google Earth Engine   NA
#> 87                            Google Earth Engine   NA
#> 88                            Google Earth Engine   NA
#> 89                            Google Earth Engine   NA
#> 90                            Google Earth Engine   NA
#> 91                            Google Earth Engine   NA
#> 92                            Google Earth Engine   NA
#> 93                            Google Earth Engine   NA
#> 94                            Google Earth Engine   NA
#> 95                   Microsoft Planetary Computer   NA
#> 96                   Microsoft Planetary Computer   NA
#> 97                   Microsoft Planetary Computer   NA
#> 98                   Microsoft Planetary Computer   NA
#> 99                Copernicus Data Space Ecosystem   NA
#> 100               Copernicus Data Space Ecosystem   NA
#> 101               Copernicus Data Space Ecosystem   NA
#> 102               Copernicus Data Space Ecosystem   NA
#> 103               Copernicus Data Space Ecosystem   NA
#> 104               Copernicus Data Space Ecosystem   NA
#> 105               Copernicus Data Space Ecosystem   NA
#> 106               Copernicus Data Space Ecosystem   NA
#> 107                           FedEO Clearinghouse   NA
#> 108        Destination Earth Data Lake (DEDL) API   NA
#> 109        Destination Earth Data Lake (DEDL) API   NA
#> 110                           FedEO Clearinghouse   NA
#> 111                           FedEO Clearinghouse   NA
#> 112                           FedEO Clearinghouse   NA
#> 113                           FedEO Clearinghouse   NA
#> 114                                    Terrascope   NA
#> 115                                    Terrascope   NA
#> 116                           FedEO Clearinghouse   NA
#> 117                           FedEO Clearinghouse   NA
#> 118                           FedEO Clearinghouse   NA
#> 119                           FedEO Clearinghouse   NA
#> 120                           FedEO Clearinghouse   NA
#> 121                           FedEO Clearinghouse   NA
#> 122                           FedEO Clearinghouse   NA
#> 123                           FedEO Clearinghouse   NA
#> 124                           FedEO Clearinghouse   NA
#> 125                           FedEO Clearinghouse   NA
#> 126                           FedEO Clearinghouse   NA
#> 127                           FedEO Clearinghouse   NA
#> 128                           FedEO Clearinghouse   NA
#> 129                           FedEO Clearinghouse   NA
#> 130       HUB Ocean´s Ocean Data Platform Catalog   NA
#> 131                  Google Earth Engine (openEO)   NA
#> 132      Copernicus Data Space Ecosystem (openEO)   NA
#> 133      Copernicus Data Space Ecosystem (openEO)   NA
#> 134      Copernicus Data Space Ecosystem (openEO)   NA
#> 135        Destination Earth Data Lake (DEDL) API   NA
#> 136        Destination Earth Data Lake (DEDL) API   NA
#> 137        Destination Earth Data Lake (DEDL) API   NA
#> 138                           FedEO Clearinghouse   NA
#> 139                           FedEO Clearinghouse   NA
#> 140                       EOC EO Products Service   NA
#> 141                           FedEO Clearinghouse   NA
#> 142                  Google Earth Engine (openEO)   NA
#> 143                  Google Earth Engine (openEO)   NA
#> 144                  Google Earth Engine (openEO)   NA
#> 145                  Google Earth Engine (openEO)   NA
#> 146                  Google Earth Engine (openEO)   NA
#> 147                  Google Earth Engine (openEO)   NA
#> 148                  Google Earth Engine (openEO)   NA
#> 149                  Google Earth Engine (openEO)   NA
#> 150                  Google Earth Engine (openEO)   NA
#> 151                  Google Earth Engine (openEO)   NA
#> 152                  Google Earth Engine (openEO)   NA
#> 153                  Google Earth Engine (openEO)   NA
#> 154                  Google Earth Engine (openEO)   NA
#> 155                  Google Earth Engine (openEO)   NA
#> 156                  Google Earth Engine (openEO)   NA
#> 157                           FedEO Clearinghouse   NA
#> 158      Copernicus Data Space Ecosystem (openEO)   NA
#> 159      Copernicus Data Space Ecosystem (openEO)   NA
#> 160                           FedEO Clearinghouse   NA
#> 161                                 VITO (openEO)   NA
#> 162                                 VITO (openEO)   NA
#> 163                  Google Earth Engine (openEO)   NA
#> 164                           FedEO Clearinghouse   NA
#> 165                             BON in a Box STAC   NA
#> 166       HUB Ocean´s Ocean Data Platform Catalog   NA
#> 167                             BON in a Box STAC   NA
#> 168                                 WeatherLayers   NA
#> 169                                 WeatherLayers   NA
#> 170                                 WeatherLayers   NA
#> 171                       Digital Earth Australia   NA
#> 172                                 WeatherLayers   NA
#> 173                                 WeatherLayers   NA
#> 174                                 WeatherLayers   NA
#> 175                        Paituli STAC (Finland)   NA
#> 176                        Paituli STAC (Finland)   NA
#> 177                        Astraea Earth OnDemand   NA
#> 178                                 WeatherLayers   NA
#> 179                      terrabyte STAC API (DLR)   NA
#> 180                  Google Earth Engine (openEO)   NA
#> 181 Earth Genome: Sentinel-2 L2A Temporal Mosaics   NA
#> 182                                  MTD STAC API   NA
#> 183 Earth Genome: Sentinel-2 L2A Temporal Mosaics   NA
#> 184                        Astraea Earth OnDemand   NA
#> 185                                        gdi-de 2026
#> 186                                        gdi-de 2026
#>                                                                                                                                                                                                                                                                                                                                       creators
#> 1                                                                                                                                                                                                                                                                                                             Vuichard, Nicolas; Papale, Dario
#> 2                                                                                                                                                                                                                                                                                           Lundstad, Elin; Brugnara, Yuri; Brönnimann, Stefan
#> 3                                                                                                                                                                                                                                                   Lagunova, Nadezhda; Miramontes, Elda; Schwenk, Tilmann; Spieß, Volkhard; Bohrmann, Gerhard
#> 4                                                                                                                                                                                                                                         Denvil, Sébastien; Foujols, Marie Alice; Caubel, Arnaud; Marti, Olivier; Dufresne, Jean-Louis et al.
#> 5                                                                                                                                                                                                                                                           Horowitz, Larry W.; Donner, Leo J.; Levy, Hiram; Naik, Vaishali; Zhao, Ming et al.
#> 6                                                                                                                                                                                                                                                                                                  Stoffelen, Ad; De Kloe, Jos; Verhoef, Anton
#> 7                                                                                                                                                                                                                                                                                                                                 McMillan, W.
#> 8                                                                                                                                                                                                                                                                                                                             Seferian, Roland
#> 9                                                                                                                                                                                                                                                                                         NASA Goddard Institute For Space Studies (NASA/GISS)
#> 10                                                                                                                                                                                                                                       Swart, Neil Cameron; Cole, Jason N.S.; Kharin, Viatcheslav V.; Lazare, Mike; Scinocca, John F. et al.
#> 11                                                                                                                                                                                                                                                                                                                         Danabasoglu, Gokhan
#> 12                                                                                                                                                                                                                                       Swart, Neil Cameron; Cole, Jason N.S.; Kharin, Viatcheslav V.; Lazare, Mike; Scinocca, John F. et al.
#> 13                                                                                                                                                                                                                                                            Schiavina, Marcello; Dijkstra, Lewis; Alessandrini, Alfredo; Melchiorri, Michele
#> 14                                                                                                                                                                                                                                                                                              European and Global Drought Observatories, EDO
#> 15                                                                                                                                                                                                                                                                                                                             Melin, Frederic
#> 16                                                                                                                                                                                             European and Global Drought Observatories, EDO; European Centre for Medium-Range Weather Forecast, ECMWF; Global Flood Awareness System, GloFAS
#> 17                                                                                                                                                                                                                                                                                                                                 Bonan, G.B.
#> 18  National Climatic Data Center/NESDIS/NOAA/U.S. Department Of Commerce; Research Data Archive/Computational And Information Systems Laboratory/National Center For Atmospheric Research/University Corporation For Atmospheric Research; Physical Sciences Laboratory/Earth System Research Laboratory/OAR/NOAA/U.S. Department Of Commerce
#> 19                                                                                                                                                                                                                                                                                                                                 Lazzara, M.
#> 20                                                                                                                         Research Data Archive/Computational and Information Systems Laboratory/National Center for Atmospheric Research/University Corporation for Atmospheric Research; European Centre for Medium-Range Weather Forecasts
#> 21                                                                                                                                                                                                                                                     Dunn, Robert J. H.; Alexander, Lisa; Donat, Markus; Zhang, Xuebin; Bador, Margot et al.
#> 22                                                                                                                                                                                                                                            Met Office Hadley Centre (MOHC); National Centers For Environmental Information-NOAA (NCEI-NOAA)
#> 23                                                                                                                                                                                                                                          Steinig, Sebastian; Abe-Ouchi, Ayako; De Boer, Agatha M.; Chan, Wing-Le; Donnadieu, Yannick et al.
#> 24                                                                                                                                                                                                                                                                  Frolking, S., T. Milliman, R. Mahtta, A. Paget, D. G. Long, and K. C. Seto
#> 25                                                                                                                                                                                                                                                                van Donkelaar, A.; Hammer, M. S; Bindle, L.; Brauer, M.; Brook, J. R. et al.
#> 26                                                                                                                                                                                                                                                                                                                            Nojiri, Yukihiro
#> 27                                                                                                                                                                                                                                                                                                                             Murata, Akihiko
#> 28                                                                                                                                                                                                                                                                                                                                            
#> 29                                                                                                                                                                                                                                                                                                                                            
#> 30                                                                                                                                                                                                                                                                                                                                            
#> 31                                                                                                                                                                                                                                                                                                                                            
#> 32                                                                                                                                                                                                                                                                                                                                            
#> 33                                                                                                                                                                                                                                                                                                                                            
#> 34                                                                                                                                                                                                                                                                                                                                            
#> 35                                                                                                                                                                                                                                                                                                                                            
#> 36                                                                                                                                                                                                                                                                                                                                            
#> 37                                                                                                                                                                                                                                                                                                                                            
#> 38                                                                                                                                                                                                                                                                                                                                            
#> 39                                                                                                                                                                                                                                                                                                                                            
#> 40                                                                                                                                                                                                                                                                                                                                            
#> 41                                                                                                                                                                                                                                                                                                                                            
#> 42                                                                                                                                                                                                                                                                                                                                            
#> 43                                                                                                                                                                                                                                                                                                                                            
#> 44                                                                                                                                                                                                                                                                                                                                            
#> 45                                                                                                                                                                                                                                                                                                                                            
#> 46                                                                                                                                                                                                                                                                                                                                            
#> 47                                                                                                                                                                                                                                                                                                                                            
#> 48                                                                                                                                                                                                                                                                                                                                            
#> 49                                                                                                                                                                                                                                                                                                                                            
#> 50                                                                                                                                                                                                                                                                                                                                            
#> 51                                                                                                                                                                                                                                                                                                                                            
#> 52                                                                                                                                                                                                                                                                                                                                            
#> 53                                                                                                                                                                                                                                                                                                                                            
#> 54                                                                                                                                                                                                                                                                                                                                            
#> 55                                                                                                                                                                                                                                                                                                                                            
#> 56                                                                                                                                                                                                                                                                                                                                            
#> 57                                                                                                                                                                                                                                                                                                                                            
#> 58                                                                                                                                                                                                                                                                                                                                            
#> 59                                                                                                                                                                                                                                                                                                                                            
#> 60                                                                                                                                                                                                                                                                                                                                            
#> 61                                                                                                                                                                                                                                                                                                                                            
#> 62                                                                                                                                                                                                                                                                                                                                            
#> 63                                                                                                                                                                                                                                                                                                                                            
#> 64                                                                                                                                                                                                                                                                                                                                            
#> 65                                                                                                                                                                                                                                                                                                                                            
#> 66                                                                                                                                                                                                                                                                                                                                            
#> 67                                                                                                                                                                                                                                                                                                                                            
#> 68                                                                                                                                                                                                                                                                                                                                            
#> 69                                                                                                                                                                                                                                                                                                                                            
#> 70                                                                                                                                                                                                                                                                                                                                            
#> 71                                                                                                                                                                                                                                                                                                                                            
#> 72                                                                                                                                                                                                                                                                                                                                            
#> 73                                                                                                                                                                                                                                                                                                                                            
#> 74                                                                                                                                                                                                                                                                                                                                            
#> 75                                                                                                                                                                                                                                                                                                                                            
#> 76                                                                                                                                                                                                                                                                                                                                            
#> 77                                                                                                                                                                                                                                                                                                                                            
#> 78                                                                                                                                                                                                                                                                                                                                            
#> 79                                                                                                                                                                                                                                                                                                                                            
#> 80                                                                                                                                                                                                                                                                                                                                            
#> 81                                                                                                                                                                                                                                                                                                                                            
#> 82                                                                                                                                                                                                                                                                                                                                            
#> 83                                                                                                                                                                                                                                                                                                                                            
#> 84                                                                                                                                                                                                                                                                                                                                            
#> 85                                                                                                                                                                                                                                                                                                                                            
#> 86                                                                                                                                                                                                                                                                                                                                            
#> 87                                                                                                                                                                                                                                                                                                                                            
#> 88                                                                                                                                                                                                                                                                                                                                            
#> 89                                                                                                                                                                                                                                                                                                                                            
#> 90                                                                                                                                                                                                                                                                                                                                            
#> 91                                                                                                                                                                                                                                                                                                                                            
#> 92                                                                                                                                                                                                                                                                                                                                            
#> 93                                                                                                                                                                                                                                                                                                                                            
#> 94                                                                                                                                                                                                                                                                                                                                            
#> 95                                                                                                                                                                                                                                                                                                                                            
#> 96                                                                                                                                                                                                                                                                                                                                            
#> 97                                                                                                                                                                                                                                                                                                                                            
#> 98                                                                                                                                                                                                                                                                                                                                            
#> 99                                                                                                                                                                                                                                                                                                                                            
#> 100                                                                                                                                                                                                                                                                                                                                           
#> 101                                                                                                                                                                                                                                                                                                                                           
#> 102                                                                                                                                                                                                                                                                                                                                           
#> 103                                                                                                                                                                                                                                                                                                                                           
#> 104                                                                                                                                                                                                                                                                                                                                           
#> 105                                                                                                                                                                                                                                                                                                                                           
#> 106                                                                                                                                                                                                                                                                                                                                           
#> 107                                                                                                                                                                                                                                                                                                                                           
#> 108                                                                                                                                                                                                                                                                                                                                           
#> 109                                                                                                                                                                                                                                                                                                                                           
#> 110                                                                                                                                                                                                                                                                                                                                           
#> 111                                                                                                                                                                                                                                                                                                                                           
#> 112                                                                                                                                                                                                                                                                                                                                           
#> 113                                                                                                                                                                                                                                                                                                                                           
#> 114                                                                                                                                                                                                                                                                                                                                           
#> 115                                                                                                                                                                                                                                                                                                                                           
#> 116                                                                                                                                                                                                                                                                                                                                           
#> 117                                                                                                                                                                                                                                                                                                                                           
#> 118                                                                                                                                                                                                                                                                                                                                           
#> 119                                                                                                                                                                                                                                                                                                                                           
#> 120                                                                                                                                                                                                                                                                                                                                           
#> 121                                                                                                                                                                                                                                                                                                                                           
#> 122                                                                                                                                                                                                                                                                                                                                           
#> 123                                                                                                                                                                                                                                                                                                                                           
#> 124                                                                                                                                                                                                                                                                                                                                           
#> 125                                                                                                                                                                                                                                                                                                                                           
#> 126                                                                                                                                                                                                                                                                                                                                           
#> 127                                                                                                                                                                                                                                                                                                                                           
#> 128                                                                                                                                                                                                                                                                                                                                           
#> 129                                                                                                                                                                                                                                                                                                                                           
#> 130                                                                                                                                                                                                                                                                                                                                           
#> 131                                                                                                                                                                                                                                                                                                                                           
#> 132                                                                                                                                                                                                                                                                                                                                           
#> 133                                                                                                                                                                                                                                                                                                                                           
#> 134                                                                                                                                                                                                                                                                                                                                           
#> 135                                                                                                                                                                                                                                                                                                                                           
#> 136                                                                                                                                                                                                                                                                                                                                           
#> 137                                                                                                                                                                                                                                                                                                                                           
#> 138                                                                                                                                                                                                                                                                                                                                           
#> 139                                                                                                                                                                                                                                                                                                                                           
#> 140                                                                                                                                                                                                                                                                                                                                           
#> 141                                                                                                                                                                                                                                                                                                                                           
#> 142                                                                                                                                                                                                                                                                                                                                           
#> 143                                                                                                                                                                                                                                                                                                                                           
#> 144                                                                                                                                                                                                                                                                                                                                           
#> 145                                                                                                                                                                                                                                                                                                                                           
#> 146                                                                                                                                                                                                                                                                                                                                           
#> 147                                                                                                                                                                                                                                                                                                                                           
#> 148                                                                                                                                                                                                                                                                                                                                           
#> 149                                                                                                                                                                                                                                                                                                                                           
#> 150                                                                                                                                                                                                                                                                                                                                           
#> 151                                                                                                                                                                                                                                                                                                                                           
#> 152                                                                                                                                                                                                                                                                                                                                           
#> 153                                                                                                                                                                                                                                                                                                                                           
#> 154                                                                                                                                                                                                                                                                                                                                           
#> 155                                                                                                                                                                                                                                                                                                                                           
#> 156                                                                                                                                                                                                                                                                                                                                           
#> 157                                                                                                                                                                                                                                                                                                                                           
#> 158                                                                                                                                                                                                                                                                                                                                           
#> 159                                                                                                                                                                                                                                                                                                                                           
#> 160                                                                                                                                                                                                                                                                                                                                           
#> 161                                                                                                                                                                                                                                                                                                                                           
#> 162                                                                                                                                                                                                                                                                                                                                           
#> 163                                                                                                                                                                                                                                                                                                                                           
#> 164                                                                                                                                                                                                                                                                                                                                           
#> 165                                                                                                                                                                                                                                                                                                                                           
#> 166                                                                                                                                                                                                                                                                                                                                           
#> 167                                                                                                                                                                                                                                                                                                                                           
#> 168                                                                                                                                                                                                                                                                                                                                           
#> 169                                                                                                                                                                                                                                                                                                                                           
#> 170                                                                                                                                                                                                                                                                                                                                           
#> 171                                                                                                                                                                                                                                                                                                                                           
#> 172                                                                                                                                                                                                                                                                                                                                           
#> 173                                                                                                                                                                                                                                                                                                                                           
#> 174                                                                                                                                                                                                                                                                                                                                           
#> 175                                                                                                                                                                                                                                                                                                                                           
#> 176                                                                                                                                                                                                                                                                                                                                           
#> 177                                                                                                                                                                                                                                                                                                                                           
#> 178                                                                                                                                                                                                                                                                                                                                           
#> 179                                                                                                                                                                                                                                                                                                                                           
#> 180                                                                                                                                                                                                                                                                                                                                           
#> 181                                                                                                                                                                                                                                                                                                                                           
#> 182                                                                                                                                                                                                                                                                                                                                           
#> 183                                                                                                                                                                                                                                                                                                                                           
#> 184                                                                                                                                                                                                                                                                                                                                           
#> 185                                                                                                                                                                                                                                                                                                                                           
#> 186                                                                                                                                                                                                                                                                                                                                           
#>                                                                                                                                                                                                                                                                                                                                                                                                             keywords
#> 1                                                                                                                                                                                                                                                                                                                         Site; LATITUDE; LONGITUDE; Time in hours; File name; Uniform resource locator/link to file
#> 2                                                                                                                                                                                                                                        Identification; Station label; Variable; LATITUDE; LONGITUDE; ELEVATION; DATE/TIME; Binary Object; A Palaeoreanalysis To Understand Decadal Climate Variability (PALAEO-RA)
#> 3   bathymetric analysis; global dataset; relief symmetry; submarine channel asymmetry; submarine channels; submarine geomorphology; width symmetry; Event label; Channel name; Name; Projection; Data source; Resolution; Cartesian coordinate, x; Cartesian coordinate, y; Width; Symmetry; Relief, mean; DEPTH, water; Slope angle; Sinuosity; Length; Relief/Width ratio; LATITUDE; Underway cruise track measur
#> 4                                                                                                                                                                                                                                                                                                                         Climate; CMIP5; IPCC; IPCC-AR5; IPCC-AR5_CMIP5; IPCC-DDC; IPSL-CM5A-MR; climate simulation
#> 5                                                                                                                                                                                                                                                                                                                             Climate; CMIP5; GFDL-CM3; IPCC; IPCC-AR5; IPCC-AR5_CMIP5; IPCC-DDC; climate simulation
#> 6                                                                                                                                                                                                                                                                                                                                             meteorology; microwave remote sensing; sea surface; stress measurement
#> 7                                       Satellite; Aqua; Earth Observation Satellites > > AQUA > Earth Observing System, AQUA > ea7fd15d-190d-43f3-bdd3-75f5d88dc3f8; Atmospheric Infrared Sounder - AIRS; Earth Remote Sensing Instruments > Passive Remote Sensing > Profilers/Sounders > > AIRS > Atmospheric Infrared Sounder > a9bd961e-1063-4f37-99b6-ecd77aa9eb40; EARTH SCIENCE > ATMOSPHERE > ATMOSPHERIC C
#> 8                                                                                                                                                                                                                                                   Climate; CDRMIP; CMIP6; CMIP6.CDRMIP.CNRM-CERFACS.CNRM-ESM2-1; CNRM-CERFACS; CNRM-ESM2-1; IPCC; IPCC-AR6; IPCC-AR6_CMIP6; IPCC-DDC; climate change; model-output
#> 9                                                                                                                                                                                                                                                             Climate; CMIP; CMIP6; CMIP6.CMIP.NASA-GISS.GISS-E2-1-G; GISS-E2-1-G; IPCC; IPCC-AR6; IPCC-AR6_CMIP6; IPCC-DDC; NASA-GISS; climate change; model-output
#> 10                                                                                                                                                                                                                                                                          Climate; C4MIP; CCCma; CMIP6; CMIP6.C4MIP.CCCma.CanESM5; CanESM5; IPCC; IPCC-AR6; IPCC-AR6_CMIP6; IPCC-DDC; climate change; model-output
#> 11                                                                                                                                                                                                                                                                     Climate; CESM2-FV2; CMIP; CMIP6; CMIP6.CMIP.NCAR.CESM2-FV2.amip; IPCC; IPCC-AR6; IPCC-AR6_CMIP6; IPCC-DDC; NCAR; climate change; model-output
#> 12                                                                                                                                                                                                                                                       Climate; CCCma; CMIP6; CMIP6.ScenarioMIP.CCCma.CanESM5.ssp119; CanESM5; IPCC; IPCC-AR6; IPCC-AR6_CMIP6; IPCC-DDC; ScenarioMIP; climate change; model-output
#> 13                                                                                                                                                                                             Regions and cities; Science and technology; Degree of Urbanisation; GHS-MTUC; GHSL; global map; Multi-temporal urban centres; Settlement model; Settlement projections; urban centre; urban cluster; urban population
#> 14                                                                                                                                                                                                                                                   Environment; CEMS; CHIRPS; Copernicus; Drought; European Drought Observatory (EDO); Global Drought Observatory (GDO); Precipitation; Precipitation Anomaly; SPI
#> 15                                                                                                                                                                                        Environment; climate change; coastal environment; GIS digital format; marine environment; marine monitoring; ocean color; particulate backscattering coefficient climatology; satellite observations; sea water protection
#> 16                                                                                                                                                                                                                                                                                                                    Environment; CEMS; Copernicus; Drought; Global Drought Observatory (GDO); Soil Moisture; World
#> 17  ATMOSPHERE, ATMOSPHERIC CHEMISTRY, CARBON AND HYDROCARBON COMPOUNDS, ATMOSPHERIC CARBON DIOXIDE,; ATMOSPHERE, ATMOSPHERIC RADIATION, HEAT FLUX, ,; BIOSPHERE, ECOLOGICAL DYNAMICS, COMMUNITY DYNAMICS, COMMUNITY STRUCTURE,; BIOSPHERE, VEGETATION, FOREST COMPOSITION/VEGETATION STRUCTURE, ,; LAND SURFACE, SOILS, SOIL MOISTURE/WATER CONTENT, ,; LAND SURFACE, SURFACE RADIATIVE PROPERTIES, ALBEDO, ,; LAND
#> 18                                                                                                                                                                                                                                                                                                                                                 EARTH SCIENCE > ATMOSPHERE > PRECIPITATION > PRECIPITATION AMOUNT
#> 19                                                                                                                                                                                                                                    Arctic; Satellite; Satellite, NASA/EOS Aqua; Satellite, NOAA AVHRR Imagery; ARCSS; NSF Arctic System Science; ACADIS; Advanced Cooperative Arctic Data and Information Service
#> 20                                                  EARTH SCIENCE > ATMOSPHERE > CLOUDS > CLOUD MICROPHYSICS > CLOUD LIQUID WATER/ICE; EARTH SCIENCE > ATMOSPHERE > AIR QUALITY > TROPOSPHERIC OZONE; EARTH SCIENCE > ATMOSPHERE > ATMOSPHERIC WATER VAPOR > WATER VAPOR INDICATORS > HUMIDITY; EARTH SCIENCE > ATMOSPHERE > ATMOSPHERIC WINDS > UPPER LEVEL WINDS; EARTH SCIENCE > ATMOSPHERE > ATMOSPHERIC WINDS &
#> 21                                                                                                                                                                                                                                                                                                                                                                Atmospheric sciences and Earth Observation Imagery
#> 22                                                                                                                                                                                                                                                                                                                                                                Atmospheric sciences and Earth Observation Imagery
#> 23                                                                                                                                                                                                                                                                                                                                                                Atmospheric sciences and Earth Observation Imagery
#> 24                                                                                                                                                                                                                                Earth and Environmental Sciences; ATMOSPHERE; Remote Sensing; ATMOSPHERIC RADIATION; Urban; Climatology/Meteorology/Atmosphere; EARTH SCIENCE; Global; REFLECTANCE; Sustainability
#> 25                                                                                                                                                                                                                                                                                                                                                                                                                  
#> 26  DATE/TIME; LATITUDE; LONGITUDE; DEPTH, water; Salinity; Temperature, water; Temperature at equilibration; Pressure, atmospheric; Pressure at equilibration; Salinity, interpolated; Pressure, atmospheric, interpolated; Depth, bathymetric, interpolated/gridded; Distance; xCO2 (air), interpolated; xCO2 (water) at equilibrator temperature (dry air); xCO2 (water) at sea surface temperature (dry air); Pa
#> 27  DATE/TIME; LATITUDE; LONGITUDE; DEPTH, water; Salinity; Temperature, water; Temperature at equilibration; Pressure, atmospheric; Pressure at equilibration; Salinity, interpolated; Pressure, atmospheric, interpolated; Depth, bathymetric, interpolated/gridded; Distance; xCO2 (air), interpolated; xCO2 (water) at equilibrator temperature (dry air); Carbon dioxide (water), partial pressure, at equilibr
#> 28                                                                                                                                                                                                                                                                                                                                                                                                           Aqua; 3
#> 29                                                                                                                                                                                                                                                                                                                                                                                                    NASA WB-57F; 2
#> 30                                                                                                                                                                                                                                                                                                                                                                                       NASA ER-2; Data Analysis; 4
#> 31                                                                                                                                                                                                                                                                                                                                                                                                          SMAP; 1C
#> 32                                                                                                                                                                                                                                                                                                                                                                                                                  
#> 33                                                                                                                                                                                                                                                                                                                                                                                                      BUOYS; Ships
#> 34                                                                                                                                                                                                                                                                                                                                                                                                                  
#> 35                                                                                                                                                                                                                                                                                                                                                                                Not provided; LANDSAT-5; LANDSAT-7
#> 36                                                                                                                                                                                                                                                                                                                                                                                                       Nimbus-4; 1
#> 37                                                                                                                                                                                                                                                                                                                                                                                                        NOAA-10; 3
#> 38                                                                                                                                                                                                                                                                                                                                                                                                        VIC-LSM; 4
#> 39   ABSECON; ALAMINOS; ANTON BRUUN; ARGO; ATLANTIS II; BERING STRAIT; C. H. DAVIS; CAPE ST MARY; CASCO; CHOFU MARU; CRAWFORD; CS Cable Enterprise; CSS Baffin; EASTWARD; ESCANABA; F/V Kagoshima Maru; FORSTER; G. B. KELEZ; GERONIMO; GILLISS; H. U. SVERDRUP; HALF MOON; HUAYAIPE; HUMBOLDT; KEITEN-MARU; KOFU MARU; KOYO-MARU; KYMA; LYNCH; MCCULLOCH; MURRE II; NERPA; NEVELSKOY; NOAA Ship Surveyor; NOAA Ship
#> 40                                                                                                                                                                                                                                                                                                                                                                                                                  
#> 41                                                                                                                                                                                                                                                                                                                                                                                                                  
#> 42                                                                                                                                                                                                                                                                                                                                                                                                                  
#> 43                                                                                                                                                                                                                                                                                                                                                                                                                  
#> 44                                                                                                                                                                                                                                                                                                                                                             WORLDVIEW-1; WORLDVIEW-2; WORLDVIEW-3; WORLDVIEW-4; 2
#> 45                                                                                                                                                                                                                                                                                                                                                                                                                  
#> 46                                                                                                                                                                                                                                                                                                                                                                                                        NOAA-16; 1
#> 47                                                                                                                                                                                                                                                                                                                                                                                                  DMSP 5D-2/F11; 2
#> 48                                                                                                                                                                                                                                                                                                                                                                                                 Aquarius_SAC-D; 3
#> 49                                                                                                                                                                                                                                                                                                                                                                                                        GCOM-C; NA
#> 50                                                                                                                                                                                                                                                                                                                                                                                                        GCOM-C; NA
#> 51                                                                                                                                                                                                                                                                                                                                                                                                        GCOM-C; NA
#> 52                                                                                                                                                                                                                                                                                                                                                                                              REANALYSIS MODELS; 4
#> 53                                                                                                                                                                                                                                                                                                                                                                                                     TROPICS/05; 2
#> 54                                                                                                                                                                                                                                                                                                                                                                                                       NOAA-21; 1B
#> 55                                                                                                                                                                                                                                                                                                                                                                                                GRACE-FO; GRACE; 3
#> 56                                                                                                                                                                                                                                                                                                                                                                                                PlanetiQ GNOMES; 2
#> 57                                                                                                                                                                                                                                                                                                                                                                                  demography; population; worldpop
#> 58                                                                                                                                                                                                                                                                                                                                                   climate; geophysical; gpm; hourly; jaxa; precipitation; weather
#> 59                                                                                                                                                                                                                                                                                                                                                                               copernicus; daily; forecast; oceans
#> 60                                                                                                                                                                                                                                                                                                                                                                       copernicus; currents; insitu; oceans; radar
#> 61                                                                                                                                                                                                                                                                                                                                                                                                copernicus; oceans
#> 62                                                                                                                                                                                                                                                                                                      air-quality; atmosphere; carbon-monoxide; copernicus; esa; eu; knmi; pollution; s5p; sentinel; sron; tropomi
#> 63                                                                                                                                                                                                                                                                                                             aspect; csp; elevation; elevation-topography; ergo; geophysical; global; landforms; slope; topography
#> 64                                                                                                                                                                                                                                                                                                                                     aerosol; atmosphere; climate; copernicus; ecmwf; forecast; particulate-matter
#> 65                                                                                                                                                                                                                cds; climate; copernicus; ecmwf; era5-land; evaporation; heat; lakes; precipitation; pressure; radiation; reanalysis; runoff; snow; soil-water; temperature; vegetation; weather-and-climate; wind
#> 66                                                                                                                                                                                                                                                                                                                                       borders; county; districts; fao; gaul; infrastructure-boundaries; table; un
#> 67                                                                                                                                                                                                                                                                                                                                      agriculture; fao; forest; global; plant-productivity; population; rural-area
#> 68                                                                                                                                                                                                                                                                                                                                                                       agriculture; fao; wapor; water; water-vapor
#> 69                                                                                                                                                                                                                                                                                                                  c2s; cloudtostreet; dartmouth; dfo; flood; gfd; inundation; surface; surface-ground-water; water
#> 70                                                                                                                                                                                                                                                                                                                                      g-portal; gcom; gcom-c; jaxa; lai; land; leaf-area-index; vegetation-indices
#> 71                                                                                                                                                                                                                                                                                                                   climate; g-portal; gcom; gcom-c; jaxa; land; land-surface-temperature; lst; weather-and-climate
#> 72                                                                                                                                                                                                                                                                                                                                   geophysical; google; jrc; landsat-derived; surface; surface-ground-water; water
#> 73                                                                                                                                                                                                                                                                                                     geophysical; google; history; jrc; landsat-derived; monthly; recurrence; surface; surface-ground-water; water
#> 74                                                                                                                                                                                                                                                                                                                                                           landsat; landsat-composite; satellite-imagery; sr; usgs
#> 75                                                                                                                                                                                                                                                                                                           cfmask; cloud; fmask; global; l8sr; landsat; lasrc; lc08; lst; reflectance; satellite-imagery; sr; usgs
#> 76                                                                                                                                                                                                                                                                                                                                                                 c2; global; landsat; satellite-imagery; toa; usgs
#> 77                                                                                                                                                                                                                                                                                                                          c2; etm; global; l7; landsat; le7; nrt; radiance; rt; satellite-imagery; t1; tier1; usgs
#> 78                                                                                                                                                                                                                                                                                                                                   c2; global; l3; landsat; lm3; mss; radiance; satellite-imagery; t1; tier1; usgs
#> 79                                                                                                                                                                                                                                                                                                                                                                     global; landsat; satellite-imagery; toa; usgs
#> 80                                                                                                                                                                                                                                                                                                                                                    elevation; forest-biomass; gedi; larse; nasa; tree-cover; usgs
#> 81                                                                                                                                                                                                                                                                                                                         hydrography; hydrosheds; merit; river-width; surface-ground-water; upstream-drainage-area
#> 82                                                                                                                                                                                                                                                                                                                         daily; global; mod09ga; modis; ndvi; surface-reflectance; terra; usgs; vegetation-indices
#> 83                                                                                                                                                                                                                                                                                                                                      abi; fdc; fire; goes; goes-17; goes-s; hotspot; nesdis; noaa; ospo; wildfire
#> 84                                                                                                                                                                                                                                                                                                                     abi; atmosphere; goes; goes-17; goes-s; mcmip; nesdis; noaa; ospo; satellite-imagery; weather
#> 85                                                                                                                                                                                                                                                                                                                                                       built; development; impervious; population; tsinghua; urban
#> 86                                                                                                                                                                                                                                                                                                                                                      chc; chg; climate; geophysical; precipitation; ucsb; weather
#> 87                                                                                                                                                                                                                                                                                                                                               hydrology; surface-ground-water; table; usgs; water; watershed; wbd
#> 88                                                                                                                                                                                                                                                                                                                                                              borders; countries; infrastructure-boundaries; table
#> 89                                                                                                                                                                                                                                                                                             geophysical; hydroatlas; hydrography; hydrology; hydrosheds; srtm; surface-ground-water; table; water; watershed; wwf
#> 90                                                                                                                                                                                                                                                                                                         geophysical; hydrography; hydrology; hydrosheds; srtm; surface-ground-water; table; water; watershed; wwf
#> 91                                                                                                                                                                                                                                                                                                                                                         global; infrastructure-boundaries; map; population; urban
#> 92                                                                                                                                                                                                                                                                                                                               classification; ecosystems; global; landcover; surface-ground-water; water; wetland
#> 93                                                                                                                                                                                                                                                                                                                                                                lst; map; surface-temperature; weather-and-climate
#> 94                                                                                                                                                                                                                                                                                                                                                            map; tasseled-cap; tcw; vegetation; vegetation-indices
#> 95                                                                                                                                                                                                                                                                                                                                              CMIP6; Climate Impact Lab; Rhodium Group; Precipitation; Temperature
#> 96                                                                                                                                                                                                                                                                                                                                                                                 Global; Land Cover; Sentinel; ESA
#> 97                                                                                                                                                                                                                                                                                                                                                                Sentinel; Landsat; HLS; Satellite; Global; Imagery
#> 98                                                                                                                                                                                                                                                                                                                                                           Sentinel; Copernicus; ESA; Satellite; Reflectance; NDVI
#> 99                                                                                                                                                                                                                                                                                                                                                          Copernicus; ESA; EU; Imagery; SAR; Radar; Satellite; CCM
#> 100                                                                                                                                                                                                                                                                                   Copernicus; CLMS; NDVI-LTS; NDVI Long-Term Statistics; vegetation monitoring; global; 10-daily; 1km; SPOT; VEGETATION; PROBA-V
#> 101                                                                                                                                                                                                                                                                                                                    MODIS; Terra; NASA; Satellite; Global; Vegetation; LAI; FPAR; Leaf Area Index; 500m; MOD15A2H
#> 102                                                                                                                                                                                                                                                                                                                                                          Sentinel; Copernicus; ESA; SLC; SAR; C-Band; EU; EC; WV
#> 103                                                                                                                                                                                                                                                                                            1000m; Aerosol; Copernicus; EC; ESA; EU; EUMETSAT; Global; PT3H; SLSTR; SL_2_WST____; Satellite; Sentinel; Sentinel-3
#> 104                                                                                                                                                                                                                                                                                                                                        Sentinel; Copernicus; ESA; Satellite; Radar; Altimetry; Land; Ice; EU; EC
#> 105                                                                                                                                                                                                                                                                                                                               Sentinel; Copernicus; ESA; Satellite; Global; Atmosphere; L1; RA-BD8; RPRO; EU; EC
#> 106                                                                                                                                                                                                                                                                                    7000m; Atmosphere; CH4; Copernicus; EC; ESA; EU; Global; L2; L2__CH4___; NRTI; PT3H; Satellite; Sentinel; Sentinel-5; TROPOMI
#> 107                                                                                                                                                                                                                                                                                                                                                                SCATSAT1; WIND SPEED; WIND DIRECTION; WIND VECTOR
#> 108 oceanographic-geographical-features; in-situ-observation; uncertainty-total-alkalinity-in-sea-water; total-alkalinity-in-sea-water; uncertainty-sea-water-ph-reported-on-total-scale; uncertainty-dissolved-inorganic-carbon-in-sea-water; sea-water-ph-reported-on-total-scale; uncertainty-surface-partial-pressure-of-carbon-dioxide-in-sea-water; surface-partial-pressure-of-carbon-dioxide-in-sea-water; u
#> 109           oceanographic-geographical-features; satellite-observation; numerical-model; eastward-wind; northward-wind; surface-downward-eastward-stress; surface-downward-northward-stress; stress-curl; stress-divergence; air-density; wind-curl; wind-divergence; near-real-time; marine-safety; coastal-marine-environment; marine-resources; weather-climate-and-seasonal-forecasting; global-ocean; level-4
#> 110                                                                                                                                                                                                                               Solid Earth; EARTH SCIENCE > SOLID EARTH; Geodetics; EARTH SCIENCE > SOLID EARTH > GEODETICS; Sun-synchronous; 250 km; Accelerometers; GPS; Radar Altimeters; GOCE; SSTI; EGG; STR
#> 111                              DIF10; EARTH SCIENCE; ATMOSPHERE; ATMOSPHERIC WATER VAPOR; WATER VAPOR INDICATORS; TOTAL PRECIPITABLE WATER; EARTH SCIENCE>ATMOSPHERE; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC WATER VAPOR; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC WATER VAPOR>WATER VAPOR INDICATORS; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC WATER VAPOR>WATER VAPOR INDICATORS>TOTAL PRECIPITABLE WATER; GOSAT-GW; AMSR3
#> 112                              DIF10; EARTH SCIENCE; ATMOSPHERE; ATMOSPHERIC WATER VAPOR; WATER VAPOR INDICATORS; TOTAL PRECIPITABLE WATER; EARTH SCIENCE>ATMOSPHERE; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC WATER VAPOR; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC WATER VAPOR>WATER VAPOR INDICATORS; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC WATER VAPOR>WATER VAPOR INDICATORS>TOTAL PRECIPITABLE WATER; GOSAT-GW; AMSR3
#> 113                                                                                                                                                                                                                                                                                                                                vito; copernicus; esa; land cover; environment; worldcover; sentinel-2; composite
#> 114                                                                                                                                                                                                                                                                                                                                vito; copernicus; esa; land cover; environment; worldcover; sentinel-2; composite
#> 115                                                                                                                                                                                                                                                                                                                                vito; copernicus; esa; land cover; environment; worldcover; sentinel-1; composite
#> 116                                                                                                                                                                                                                                                                                                             vito; terrascope; copernicus; esa; sentinel-5p; tropomi; level-3; atmospheric components; so2; daily
#> 117                                                                                                                                                                                                                                                         hyperspectral; earth observation; in-orbit demonstration; vis; nir; vito; terrascope; esa; orthoimagery; iperlite; radiometry; environment; level-2; l2a
#> 118                                                                                                                                                                                                                                                                                                      vito; terrascope; copernicus; esa; sentinel-5p; tropomi; level-3; atmospheric components; no2; cams; yearly
#> 119    DIF10; Surface Wind Speed and Direction; ECV; DMSP-F08; DMSP-F10; DMSP-F11; DMSP-F13; DMSP-F14; DMSP-F15; DMSP-F16; DMSP-F17; DMSP-F18; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC WINDS>SURFACE WINDS>WIND SPEED; EARTH SCIENCE>SPECTRAL/ENGINEERING>MICROWAVE; DMSP 5D-2/F8; DMSP 5D-2/F10; DMSP 5D-2/F11; DMSP 5D-2/F13; DMSP 5D-2/F14; DMSP 5D-3/F15; DMSP 5D-3/F16; DMSP 5D-3/F17; DMSP 5D-3/F18; SSM/I; SSMIS
#> 120                                                                                                                                                                                                                                                                                                                                DIF10; Aerosol Properties; ECV; EARTH SCIENCE>ATMOSPHERE>AEROSOLS; ENVISAT; GOMOS
#> 121                                                                                                                                                               DIF10; FAPAR; ECV; AVHRR/2; AVHRR/3; EARTH SCIENCE>BIOSPHERE>VEGETATION>PHOTOSYNTHETICALLY ACTIVE RADIATION>FRACTION OF ABSORBED PHOTOSYNTHETICALLY ACTIVE RADIATION (FAPAR); NOAA-11; NOAA-14; NOAA-16; NOAA-18; NOAA-7; NOAA-9; AVHRR-2; AVHRR-3
#> 122                                                                                                                                                                                                                                                                        DIF10; Earth Radiation Budget; ECV; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC RADIATION>EARTH RADIATION BUDGET; METEOSAT-8; METEOSAT-9; SEVIRI
#> 123                                                                                                                                                                                                                                                                                         DIF10; Lakes; ECV; EARTH SCIENCE>BIOSPHERE>ECOSYSTEMS>FRESHWATER ECOSYSTEMS>LAKE/POND>MONTANE LAKE; LANDSAT-8; OLI; TIRS
#> 124                                                                                                                                                                                                                                                                                                                    DIF10; Aerosol Properties; ECV; EARTH SCIENCE>ATMOSPHERE>AEROSOLS; PARASOL; POLDER; Parasol-1
#> 125                                                                                                                                                                                             DIF10; Upper-air Wind; ECV; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC WINDS>UPPER LEVEL WINDS; METEOSAT-10; METEOSAT-2; METEOSAT-3; METEOSAT-4; METEOSAT-5; METEOSAT-6; METEOSAT-7; METEOSAT-8; METEOSAT-9; SEVIRI; MVIRI
#> 126                                                                                                                           DIF10; Albedo; ECV; AVHRR/3; AVHRR/2; SNPP; VIIRS; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC RADIATION>ALBEDO; METOP-A; METOP-B; METOP-C; NOAA-10; NOAA-11; NOAA-12; NOAA-14; NOAA-15; NOAA-16; NOAA-17; NOAA-18; NOAA-19; NOAA-6; NOAA-7; NOAA-8; NOAA-9; TIROS-N; AVHRR-3; AVHRR; AVHRR-2
#> 127                                                                                                                                                                                              DIF10; Cloud Properties; ECV; AVHRR/3; AVHRR/2; EARTH SCIENCE>ATMOSPHERE>CLOUDS>CLOUD PROPERTIES; METOP-A; NOAA-11; NOAA-12; NOAA-14; NOAA-15; NOAA-16; NOAA-17; NOAA-18; NOAA-19; NOAA-7; NOAA-9; AVHRR-3; AVHRR-2
#> 128                                                                                                                                                                                                                                                                                                   DIF10; Cloud Properties; ECV; EARTH SCIENCE>ATMOSPHERE>CLOUDS>CLOUD PROPERTIES; METEOSAT-8; METEOSAT-9; SEVIRI
#> 129                                                                                                                                                                                                                                                                                  DIF10; Earth Radiation Budget; ECV; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC RADIATION>EARTH RADIATION BUDGET; SORCE; SIM; SOLSTICE
#> 130                                                                                                                                                                                                                                                                                                                                                    seafloor; deep sea; seamounts; global; topography; bathymetry
#> 131                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 132                                                                                                                                                                                                                                                                                 Copernicus; CLMS; GDMP; Gross Dry Matter Productivity; vegetation productivity; global; 10-daily; 1km; SPOT; VEGETATION; PROBA-V
#> 133                                                                                                                                                                                                                                                                                                                         Copernicus; CLMS; LST; Land Surface Temperature; thermal infrared; global; 10-daily; 3km
#> 134                                                                                                                                                                                                                                                                                                               Copernicus; CLMS; SCE; Snow Cover Extent; cryosphere; Northern Hemisphere; daily; 1km; SNPP; VIIRS
#> 135                                                                                                                         Land; Land Cover; Crop Monitoring; Leaf Area Index; Chlorophyll; Coastal Zone Monitoring; Inland Water Monitoring; Glacier Monitoring; Ice Extent Mapping; Snow Cover Monitoring; Flood Mapping; Lava Flow Mapping; Burned Area Monitoring; Level 1 Data; ESA; Copernicus; Sentinel; MSI
#> 136                                                                                                                                                                                                                                                                                                                                                                                         Atmosphere; Level 1 Data
#> 137                                                                                                                                                                                                                                                                                                                                                                Land; Level 1 Data; Ocean; Radar Backscatter NRCS
#> 138                                                                                                                                                                                                                  DIF10; Land; Ocean; Ocean Surface Wind; Radar Backscatter NRCS; Soil Moisture; EARTH SCIENCE>LAND SURFACE; EARTH SCIENCE>AGRICULTURE>SOILS>SOIL MOISTURE/WATER CONTENT; METOP-A; METOP-B; ASCAT
#> 139                                                                                                                                                                                                                                                                                                                                                                                     L1B_OBS___; L1C_FLXSYN; FLEX
#> 140                                                                                                                                                                                                                                                                                                                                       EOC; GlobalSnowPack; MODIS; Terra; Aqua; Snow; Snow Cover Duration; Yearly
#> 141                                                                                                                             Aerosols; EARTH SCIENCE > ATMOSPHERE > AEROSOLS; Atmosphere; EARTH SCIENCE > ATMOSPHERE; Atmospheric Radiation; EARTH SCIENCE > ATMOSPHERE > ATMOSPHERIC RADIATION; Clouds; EARTH SCIENCE > ATMOSPHERE > CLOUDS; Sun-synchronous; ALL_RAD_2B; Lidar/Laser Sounders; EarthCARE; ATLID
#> 142                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 143                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 144                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 145                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 146                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 147                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 148                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 149                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 150                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 151                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 152                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 153                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 154                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 155                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 156                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 157                                                                                        Land Surface; EARTH SCIENCE > LAND SURFACE; Mapping and Cartography; Natural Hazards and Disaster Risk; EARTH SCIENCE > HUMAN DIMENSIONS > NATURAL HAZARDS; Sun-synchronous; VIS (0.40 - 0.75) µm; NIR (0.75 - 1.30) µm; High Resolution - HR (5 - 20) m; 630 km; 77 km; Imaging Spectrometers/Radiometers; RapidEye; MSI
#> 158                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 159                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 160                                                       Solid Earth; EARTH SCIENCE > SOLID EARTH; Geomagnetism; EARTH SCIENCE > SOLID EARTH > GEOMAGNETISM; Drifting, near polar; at beginning of mission: 462 km for Swarm A and C, 511 km for Swarm B; Laser Ranging; Accelerometers; Magnetic Field/Electric Field Instruments; GPS; MAGNETOMETERS; Radar Altimeters; Swarm; ACC; EFI; VFM; GPSR; ASM; LRR; STR
#> 161                                                                                                                                                                                                                                                                                   vito; terrascope; copernicus; esa; orthoimagery; sentinel-2; msi; level-3; radiometry; water quality; water index; chlorophyll
#> 162                                                                                                                                                                                                                                                                                                      vito; terrascope; copernicus; esa; sentinel-5p; tropomi; level-3; atmospheric components; no2; cams; yearly
#> 163                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 164                                                                                                                                                                                                 ESA; CCI; satellite; TANSAT; atmosphere; carbon dioxide; CO2; orthoimagery; EARTH SCIENCE>ATMOSPHERE; EARTH SCIENCE>ATMOSPHERE>ATMOSPHERIC CHEMISTRY>CARBON AND HYDROCARBON COMPOUNDS>ATMOSPHERIC CARBON DIOXIDE
#> 165                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 166 conflict analysis; fisheries; WWF; methodology; technical documentation; data sources; climate change; Ocean Futures; risk assessment; research methods; food security; conflict history; fisheries conflict; hotspots; territorial disputes; marine protected areas; population data; biomass projections; composite indicators; integrated data; foreign vessels; fishing effort; EEZ; GDP; percentage change;
#> 167                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 168                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 169                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 170                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 171                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 172                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 173                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 174                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 175                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 176                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 177                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 178                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 179                                                                                                                                                                                                                                                                                                                                                     NASA; MODIS; Satellite; Global; Vegetation; MOD09GQ; MYD09GQ
#> 180                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 181                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 182                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 183                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 184                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 185                                                                                                                                                                                                                                                                                                                                                                                             infoMapAccessService
#> 186                                                                                                                                                                                                                                                                                                                                                                   opendata; Öffentliche Pläne; ENVI; REGI; hmbtg
#>                                                                                                                                        themes
#> 1                                                                                                                         climate and weather
#> 2                                                                                                   terrain and elevation;climate and weather
#> 3                                                                                               terrain and elevation;bathymetry and seafloor
#> 4                                                                                                                         climate and weather
#> 5                                                                                                                         climate and weather
#> 6                                                                                                       climate and weather;oceans and coasts
#> 7                                                                                            atmosphere and air quality;imagery and base maps
#> 8                                                                                                                         climate and weather
#> 9                                                                                                                         climate and weather
#> 10                                                                                                                        climate and weather
#> 11                                                                                                                        climate and weather
#> 12                                                                                                                        climate and weather
#> 13                                                                                                                 population and settlements
#> 14                                                                                                        climate and weather;natural hazards
#> 15                                                                                                      climate and weather;oceans and coasts
#> 16                                                                                                   soil;water and hydrology;natural hazards
#> 17                    vegetation and forests;soil;climate and weather;atmosphere and air quality;water and hydrology;snow, ice and permafrost
#> 18                                                                                             climate and weather;atmosphere and air quality
#> 19                                                                                                                        climate and weather
#> 20                                                                                             climate and weather;atmosphere and air quality
#> 21                                                                                             climate and weather;atmosphere and air quality
#> 22                                                                                             climate and weather;atmosphere and air quality
#> 23                                                                                                                 atmosphere and air quality
#> 24                                                                  climate and weather;atmosphere and air quality;population and settlements
#> 25                                                                                      atmosphere and air quality;population and settlements
#> 26                                                   atmosphere and air quality;bathymetry and seafloor;climate and weather;oceans and coasts
#> 27                                                   atmosphere and air quality;bathymetry and seafloor;climate and weather;oceans and coasts
#> 28                                                                                                                   snow, ice and permafrost
#> 29              vegetation and forests;climate and weather;atmosphere and air quality;population and settlements;transport and infrastructure
#> 30                      climate and weather;atmosphere and air quality;water and hydrology;transport and infrastructure;mobility and movement
#> 31                                                                                                                        climate and weather
#> 32                                                                                                                        climate and weather
#> 33                                                                                                                        climate and weather
#> 34                                                                                  climate and weather;water and hydrology;oceans and coasts
#> 35                                                                                                                                           
#> 36                                                                                                                        climate and weather
#> 37                                                                                                                        climate and weather
#> 38                                                                         soil;terrain and elevation;climate and weather;water and hydrology
#> 39                                                                                                                          oceans and coasts
#> 40                                                                                                                          oceans and coasts
#> 41                                                                           climate and weather;atmosphere and air quality;oceans and coasts
#> 42                                                                                                      climate and weather;oceans and coasts
#> 43                                                                                                                                           
#> 44                                                                                                    terrain and elevation;oceans and coasts
#> 45                            geology and geophysics;climate and weather;snow, ice and permafrost;oceans and coasts;socio-economic and health
#> 46                                                                                                                        climate and weather
#> 47                                                                                                                        climate and weather
#> 48                                                                                                                          oceans and coasts
#> 49    vegetation and forests;geology and geophysics;climate and weather;atmosphere and air quality;snow, ice and permafrost;oceans and coasts
#> 50                                                                                                                 atmosphere and air quality
#> 51                                                                                                                 atmosphere and air quality
#> 52                                                                                                                        climate and weather
#> 53                                                                                                                        climate and weather
#> 54                                                                                               atmosphere and air quality;oceans and coasts
#> 55                                                                                                      water and hydrology;oceans and coasts
#> 56                                                                                             climate and weather;atmosphere and air quality
#> 57                                                                                                                 population and settlements
#> 58                                                                                                 geology and geophysics;climate and weather
#> 59                                                                                                                          oceans and coasts
#> 60                                                                                                                          oceans and coasts
#> 61                                                                                                                          oceans and coasts
#> 62                                                                                                                 atmosphere and air quality
#> 63                                                                                               geology and geophysics;terrain and elevation
#> 64                                                                                             climate and weather;atmosphere and air quality
#> 65                                               vegetation and forests;soil;climate and weather;water and hydrology;snow, ice and permafrost
#> 66                                                                                         boundaries and places;transport and infrastructure
#> 67                                                                                                         vegetation and forests;agriculture
#> 68                                                                                                            agriculture;climate and weather
#> 69                                                                                                                        water and hydrology
#> 70                                                                                                                     vegetation and forests
#> 71                                                                                                                        climate and weather
#> 72                                                                                                 geology and geophysics;water and hydrology
#> 73                                                                                                                     geology and geophysics
#> 74                                                                                                               transport and infrastructure
#> 75                                                                           climate and weather;atmosphere and air quality;oceans and coasts
#> 76                                                                                           terrain and elevation;atmosphere and air quality
#> 77                                                                                                                      terrain and elevation
#> 78                                                                                                                      terrain and elevation
#> 79                                                                                                                 atmosphere and air quality
#> 80                                                                                               vegetation and forests;terrain and elevation
#> 81                                                                                                                        water and hydrology
#> 82                                                                                                                     vegetation and forests
#> 83                                                                                                                            natural hazards
#> 84                                                                                             climate and weather;atmosphere and air quality
#> 85                                                                                         land cover and land use;population and settlements
#> 86                                                                                 geology and geophysics;climate and weather;natural hazards
#> 87                                                                                                  water and hydrology;boundaries and places
#> 88                                                                                         boundaries and places;transport and infrastructure
#> 89                                                                           geology and geophysics;terrain and elevation;water and hydrology
#> 90                                                                           geology and geophysics;terrain and elevation;water and hydrology
#> 91                                                              population and settlements;boundaries and places;transport and infrastructure
#> 92                                                                                                land cover and land use;water and hydrology
#> 93                                                                                              climate and weather;socio-economic and health
#> 94                                                                                           vegetation and forests;socio-economic and health
#> 95                                                                                                                        climate and weather
#> 96                                                                                                                    land cover and land use
#> 97                                                                                                                 atmosphere and air quality
#> 98                                                                                                                     vegetation and forests
#> 99                                                                               geology and geophysics;climate and weather;oceans and coasts
#> 100                                                                                                                    vegetation and forests
#> 101                                                                                                                    vegetation and forests
#> 102                                                                                                                         oceans and coasts
#> 103                                                                                            climate and weather;atmosphere and air quality
#> 104                                                                                                                  snow, ice and permafrost
#> 105                                                                                                                atmosphere and air quality
#> 106                                                                                                                atmosphere and air quality
#> 107                                                                                                                       climate and weather
#> 108                                                                          climate and weather;atmosphere and air quality;oceans and coasts
#> 109                                                                                                     climate and weather;oceans and coasts
#> 110                                                                                                                                          
#> 111                                                                                                                atmosphere and air quality
#> 112                                                                                                                atmosphere and air quality
#> 113                                                                                                                   land cover and land use
#> 114                                                                                                                   land cover and land use
#> 115                                                                                                                   land cover and land use
#> 116                                                                                                                atmosphere and air quality
#> 117                                                                                              vegetation and forests;imagery and base maps
#> 118                                                                                                                atmosphere and air quality
#> 119                                                                          climate and weather;atmosphere and air quality;oceans and coasts
#> 120                                                                     geology and geophysics;climate and weather;atmosphere and air quality
#> 121                                                                                    vegetation and forests;agriculture;climate and weather
#> 122                                                                                            climate and weather;atmosphere and air quality
#> 123                                                                                                   climate and weather;water and hydrology
#> 124                                                                                            climate and weather;atmosphere and air quality
#> 125                                                                                            climate and weather;atmosphere and air quality
#> 126                                                                   climate and weather;atmosphere and air quality;snow, ice and permafrost
#> 127                                                                                            climate and weather;atmosphere and air quality
#> 128                                                                                            climate and weather;atmosphere and air quality
#> 129                                                   climate and weather;atmosphere and air quality;water and hydrology;energy and resources
#> 130                                                                                             terrain and elevation;bathymetry and seafloor
#> 131                                                                                                                population and settlements
#> 132                                                                                                                    vegetation and forests
#> 133                                                                                                                       climate and weather
#> 134                                                                                                                  snow, ice and permafrost
#> 135 land cover and land use;vegetation and forests;agriculture;water and hydrology;snow, ice and permafrost;oceans and coasts;natural hazards
#> 136                                                                                                                atmosphere and air quality
#> 137                                                                                                                         oceans and coasts
#> 138                                                                                    agriculture;soil;water and hydrology;oceans and coasts
#> 139                                                                                                                                          
#> 140                                                                                                                  snow, ice and permafrost
#> 141                                                                                                                atmosphere and air quality
#> 142                                                                                                                       climate and weather
#> 143                                                                                                                       climate and weather
#> 144                                                                                                                    vegetation and forests
#> 145                                                                                                                    vegetation and forests
#> 146                                                                                                                    vegetation and forests
#> 147                                                                                                                                          
#> 148                                                                                                                atmosphere and air quality
#> 149                                                                                                                       climate and weather
#> 150                                                                                                                       climate and weather
#> 151                                                                                                                    vegetation and forests
#> 152                                                                                                                       climate and weather
#> 153                                                                                                                                          
#> 154                                                                 climate and weather;atmosphere and air quality;population and settlements
#> 155                                                                                                                       climate and weather
#> 156                                                                                                                       climate and weather
#> 157                                                                                                                           natural hazards
#> 158                                                                                                                                          
#> 159                                                                                                                atmosphere and air quality
#> 160                                                                                                                                          
#> 161                                                                            vegetation and forests;oceans and coasts;imagery and base maps
#> 162                                                                                                                atmosphere and air quality
#> 163                                                                                                                       climate and weather
#> 164                                                                      climate and weather;atmosphere and air quality;imagery and base maps
#> 165                                                                                                                       climate and weather
#> 166      vegetation and forests;climate and weather;oceans and coasts;socio-economic and health;planning, protected areas and land management
#> 167                                                                                                                     terrain and elevation
#> 168                                                                                                                                          
#> 169                                                                                                                         oceans and coasts
#> 170                                                                                                                                          
#> 171                                                                                                                                          
#> 172                                                                                                                                          
#> 173                                                                                                                                          
#> 174                                                                                                                         oceans and coasts
#> 175                                                                                                        vegetation and forests;agriculture
#> 176                                                                                                                    vegetation and forests
#> 177                                                                                                                                          
#> 178                                                                                                                                          
#> 179                                                                                                                    vegetation and forests
#> 180                                                bathymetry and seafloor;atmosphere and air quality;oceans and coasts;imagery and base maps
#> 181                                                                                                                     imagery and base maps
#> 182                                                                                                                     terrain and elevation
#> 183                                                                                                                     imagery and base maps
#> 184                                                                                                                                          
#> 185                                                                                             planning, protected areas and land management
#> 186                                                                                                              transport and infrastructure
#>           theme_basis                                           data_types
#> 1   title or keywords                                         model output
#> 2   title or keywords                       station or observation network
#> 3   title or keywords                                         model output
#> 4   title or keywords                            gridded data;model output
#> 5   title or keywords                            gridded data;model output
#> 6   title or keywords                       gridded data;satellite product
#> 7   title or keywords                                    satellite product
#> 8   title or keywords                            gridded data;model output
#> 9   title or keywords                            gridded data;model output
#> 10  title or keywords                            gridded data;model output
#> 11  title or keywords                            gridded data;model output
#> 12  title or keywords                            gridded data;model output
#> 13  title or keywords                        gridded data;map;model output
#> 14  title or keywords     satellite product;station or observation network
#> 15  title or keywords                                    satellite product
#> 16  title or keywords     satellite product;station or observation network
#> 17  title or keywords                                         model output
#> 18  title or keywords                                         gridded data
#> 19        description                                    satellite product
#> 20  title or keywords                                         gridded data
#> 21  title or keywords                                    satellite product
#> 22  title or keywords     satellite product;station or observation network
#> 23  title or keywords                                    satellite product
#> 24  title or keywords                                    satellite product
#> 25  title or keywords                       gridded data;satellite product
#> 26  title or keywords                        gridded data;map;model output
#> 27  title or keywords                        gridded data;map;model output
#> 28  title or keywords                                         gridded data
#> 29        description                                aerial or UAV imagery
#> 30        description                                    satellite product
#> 31  title or keywords                       gridded data;satellite product
#> 32  title or keywords                                         model output
#> 33  title or keywords                       station or observation network
#> 34        description                                         gridded data
#> 35                                                       satellite product
#> 36  title or keywords                                         gridded data
#> 37        description                                         gridded data
#> 38        description                                         gridded data
#> 39  title or keywords                       station or observation network
#> 40  title or keywords                                         model output
#> 41        description                       gridded data;satellite product
#> 42  title or keywords                       gridded data;satellite product
#> 43                                                       satellite product
#> 44        description                                    satellite product
#> 45        description                                         gridded data
#> 46  title or keywords                                    satellite product
#> 47  title or keywords                                    satellite product
#> 48  title or keywords                       gridded data;satellite product
#> 49        description                                    satellite product
#> 50  title or keywords                                                  map
#> 51  title or keywords                                    satellite product
#> 52  title or keywords                                         model output
#> 53  title or keywords                                    satellite product
#> 54        description                                    satellite product
#> 55  title or keywords                                    satellite product
#> 56        description                                    satellite product
#> 57  title or keywords                                         gridded data
#> 58  title or keywords                   gridded data;map;satellite product
#> 59  title or keywords                       gridded data;satellite product
#> 60  title or keywords                       gridded data;satellite product
#> 61  title or keywords                       gridded data;satellite product
#> 62  title or keywords                       gridded data;satellite product
#> 63  title or keywords                       gridded data;satellite product
#> 64  title or keywords                       gridded data;satellite product
#> 65  title or keywords          gridded data;model output;satellite product
#> 66  title or keywords                                         vector layer
#> 67  title or keywords                                         gridded data
#> 68  title or keywords                                         gridded data
#> 69  title or keywords                       gridded data;satellite product
#> 70  title or keywords                                         gridded data
#> 71  title or keywords                                         gridded data
#> 72  title or keywords                       gridded data;satellite product
#> 73  title or keywords                       gridded data;satellite product
#> 74        description                       gridded data;satellite product
#> 75        description                       gridded data;satellite product
#> 76        description                       gridded data;satellite product
#> 77        description                       gridded data;satellite product
#> 78        description                       gridded data;satellite product
#> 79        description                       gridded data;satellite product
#> 80  title or keywords                       gridded data;satellite product
#> 81  title or keywords                                         gridded data
#> 82  title or keywords                       gridded data;satellite product
#> 83  title or keywords                       gridded data;satellite product
#> 84  title or keywords                       gridded data;satellite product
#> 85  title or keywords                                         gridded data
#> 86  title or keywords          gridded data;station or observation network
#> 87  title or keywords                                         vector layer
#> 88  title or keywords                                         vector layer
#> 89  title or keywords                       satellite product;vector layer
#> 90  title or keywords                       satellite product;vector layer
#> 91  title or keywords                                     gridded data;map
#> 92  title or keywords                                         gridded data
#> 93  title or keywords                   gridded data;map;satellite product
#> 94  title or keywords                   gridded data;map;satellite product
#> 95  title or keywords                            gridded data;model output
#> 96  title or keywords                       gridded data;satellite product
#> 97        description                       gridded data;satellite product
#> 98  title or keywords                       gridded data;satellite product
#> 99        description                       gridded data;satellite product
#> 100 title or keywords                       gridded data;satellite product
#> 101 title or keywords                       gridded data;satellite product
#> 102       description                       gridded data;satellite product
#> 103 title or keywords                       gridded data;satellite product
#> 104 title or keywords                       gridded data;satellite product
#> 105 title or keywords                       gridded data;satellite product
#> 106 title or keywords                       gridded data;satellite product
#> 107 title or keywords                            gridded data;vector layer
#> 108 title or keywords                                         gridded data
#> 109 title or keywords                       gridded data;satellite product
#> 110                                                           gridded data
#> 111 title or keywords                                         gridded data
#> 112 title or keywords                                         gridded data
#> 113 title or keywords                       gridded data;satellite product
#> 114 title or keywords                       gridded data;satellite product
#> 115 title or keywords                       gridded data;satellite product
#> 116 title or keywords                       gridded data;satellite product
#> 117 title or keywords aerial or UAV imagery;gridded data;satellite product
#> 118 title or keywords                       gridded data;satellite product
#> 119 title or keywords                                         gridded data
#> 120 title or keywords                            gridded data;model output
#> 121 title or keywords                       gridded data;satellite product
#> 122 title or keywords                                         gridded data
#> 123 title or keywords                       gridded data;satellite product
#> 124 title or keywords                                         gridded data
#> 125 title or keywords                            gridded data;model output
#> 126 title or keywords          gridded data;model output;satellite product
#> 127 title or keywords                       gridded data;satellite product
#> 128 title or keywords                                         gridded data
#> 129 title or keywords                            gridded data;model output
#> 130 title or keywords                                         gridded data
#> 131 title or keywords                                         gridded data
#> 132 title or keywords                       gridded data;satellite product
#> 133 title or keywords                       gridded data;satellite product
#> 134 title or keywords                       gridded data;satellite product
#> 135 title or keywords                   gridded data;map;satellite product
#> 136 title or keywords                       gridded data;satellite product
#> 137 title or keywords                       gridded data;satellite product
#> 138 title or keywords                       gridded data;satellite product
#> 139                                                           gridded data
#> 140 title or keywords                       gridded data;satellite product
#> 141 title or keywords                    gridded data;lidar or point cloud
#> 142 title or keywords                       gridded data;satellite product
#> 143 title or keywords                                         gridded data
#> 144 title or keywords                       gridded data;satellite product
#> 145 title or keywords                       gridded data;satellite product
#> 146       description                                         gridded data
#> 147                                         gridded data;satellite product
#> 148       description                       gridded data;satellite product
#> 149 title or keywords                       gridded data;satellite product
#> 150 title or keywords                       gridded data;satellite product
#> 151 title or keywords                       gridded data;satellite product
#> 152 title or keywords                                         gridded data
#> 153                                         gridded data;satellite product
#> 154       description                       gridded data;satellite product
#> 155 title or keywords                       gridded data;satellite product
#> 156 title or keywords                       gridded data;satellite product
#> 157 title or keywords                                     gridded data;map
#> 158                                         gridded data;satellite product
#> 159 title or keywords                       gridded data;satellite product
#> 160                                                           gridded data
#> 161 title or keywords aerial or UAV imagery;gridded data;satellite product
#> 162 title or keywords                       gridded data;satellite product
#> 163 title or keywords                                         gridded data
#> 164 title or keywords aerial or UAV imagery;gridded data;satellite product
#> 165 title or keywords                            gridded data;model output
#> 166 title or keywords                            gridded data;model output
#> 167 title or keywords                                         gridded data
#> 168                                                           gridded data
#> 169 title or keywords                                         gridded data
#> 170                                                           gridded data
#> 171                                         gridded data;satellite product
#> 172                                                           gridded data
#> 173                                                           gridded data
#> 174 title or keywords                                         gridded data
#> 175 title or keywords                                         gridded data
#> 176 title or keywords                                         gridded data
#> 177                                                           gridded data
#> 178                                                           gridded data
#> 179 title or keywords                       gridded data;satellite product
#> 180       description                       gridded data;satellite product
#> 181 title or keywords                       gridded data;satellite product
#> 182 title or keywords                       gridded data;satellite product
#> 183       description                       gridded data;satellite product
#> 184                                      gridded data;lidar or point cloud
#> 185 title or keywords                                      web map service
#> 186 title or keywords                         vector layer;web map service
#>               data_kind                    platforms resolution_m
#> 1      layer or product                                        NA
#> 2   observation network                                        NA
#> 3      layer or product                                        NA
#> 4      layer or product                                        NA
#> 5      layer or product                                        NA
#> 6      layer or product                                        NA
#> 7      layer or product                                        NA
#> 8      layer or product                                        NA
#> 9      layer or product                                        NA
#> 10     layer or product                                        NA
#> 11     layer or product                                        NA
#> 12     layer or product                                        NA
#> 13     layer or product                                        NA
#> 14     layer or product                                        NA
#> 15     layer or product                        VIIRS      4000.00
#> 16     layer or product                                   5556.00
#> 17     layer or product                                        NA
#> 18     layer or product                                 445280.00
#> 19     layer or product                        AVHRR           NA
#> 20     layer or product                                        NA
#> 21     layer or product                                        NA
#> 22     layer or product                                        NA
#> 23     layer or product                                        NA
#> 24     layer or product                                   5566.00
#> 25     layer or product                  MODIS;VIIRS           NA
#> 26     layer or product                                        NA
#> 27     layer or product                                        NA
#> 28     layer or product                                  25000.00
#> 29     layer or product                          UAV           NA
#> 30     layer or product                                        NA
#> 31     layer or product                         SMAP     36000.00
#> 32     layer or product                                        NA
#> 33  observation network                                 111320.00
#> 34     layer or product                                        NA
#> 35     layer or product                      Landsat           NA
#> 36     layer or product                                  22600.00
#> 37     layer or product                                        NA
#> 38     layer or product                                 111320.00
#> 39  observation network                                        NA
#> 40     layer or product                                        NA
#> 41     layer or product                                  16000.00
#> 42     layer or product                        AVHRR     27830.00
#> 43     layer or product             GOES or Himawari           NA
#> 44     layer or product Maxar (WorldView, QuickBird)           NA
#> 45     layer or product                                        NA
#> 46     layer or product                  GPM or TRMM     16000.00
#> 47     layer or product                                        NA
#> 48     layer or product                                  27830.00
#> 49     layer or product                                    250.00
#> 50     layer or product                                        NA
#> 51     layer or product                                        NA
#> 52     layer or product                                 125235.00
#> 53     layer or product                                        NA
#> 54     layer or product                        VIIRS           NA
#> 55     layer or product                        GRACE           NA
#> 56     layer or product                                        NA
#> 57     layer or product                                        NA
#> 58     layer or product                  GPM or TRMM     11132.00
#> 59     layer or product                                 445280.00
#> 60     layer or product                                        NA
#> 61     layer or product                        MODIS      4000.00
#> 62     layer or product                  Sentinel-5P           NA
#> 63     layer or product                         SRTM        30.00
#> 64     layer or product                                        NA
#> 65     layer or product                                        NA
#> 66     layer or product                                    500.00
#> 67     layer or product                                    100.00
#> 68     layer or product                                        NA
#> 69     layer or product                        MODIS           NA
#> 70     layer or product                                        NA
#> 71     layer or product                                        NA
#> 72     layer or product                      Landsat           NA
#> 73     layer or product                      Landsat           NA
#> 74     layer or product                      Landsat           NA
#> 75     layer or product                      Landsat    170000.00
#> 76     layer or product                      Landsat           NA
#> 77     layer or product                      Landsat           NA
#> 78     layer or product                      Landsat           NA
#> 79     layer or product                      Landsat           NA
#> 80     layer or product                         GEDI           NA
#> 81     layer or product                                        NA
#> 82     layer or product                        MODIS           NA
#> 83     layer or product             GOES or Himawari           NA
#> 84     layer or product             GOES or Himawari      2000.00
#> 85     layer or product                                     30.00
#> 86     layer or product                                   5566.00
#> 87     layer or product                                        NA
#> 88     layer or product                                        NA
#> 89     layer or product                         SRTM           NA
#> 90     layer or product                         SRTM       463.05
#> 91     layer or product                                        NA
#> 92     layer or product                                     10.00
#> 93     layer or product                        MODIS      1000.00
#> 94     layer or product                        MODIS      1000.00
#> 95     layer or product                                        NA
#> 96     layer or product        Sentinel-1;Sentinel-2        10.00
#> 97     layer or product           Landsat;Sentinel-2        30.00
#> 98     layer or product  Sentinel-3;SPOT or Pleiades           NA
#> 99     layer or product                                        NA
#> 100    layer or product                                   1000.00
#> 101    layer or product                        MODIS       500.00
#> 102    layer or product                   Sentinel-1           NA
#> 103    layer or product                   Sentinel-3      1000.00
#> 104    layer or product                   Sentinel-3           NA
#> 105    layer or product                  Sentinel-5P           NA
#> 106    layer or product                  Sentinel-5P           NA
#> 107    layer or product                                        NA
#> 108    layer or product                                  27830.00
#> 109    layer or product                                  13915.00
#> 110    layer or product                                        NA
#> 111    layer or product                                  25000.00
#> 112    layer or product                                  10000.00
#> 113    layer or product                   Sentinel-2        20.00
#> 114    layer or product                   Sentinel-2        10.00
#> 115    layer or product                   Sentinel-1        10.00
#> 116    layer or product                  Sentinel-5P           NA
#> 117    layer or product                                        NA
#> 118    layer or product                  Sentinel-5P           NA
#> 119    layer or product                                        NA
#> 120    layer or product                                        NA
#> 121    layer or product                        AVHRR           NA
#> 122    layer or product                                        NA
#> 123    layer or product                      Landsat           NA
#> 124    layer or product                                        NA
#> 125    layer or product                                        NA
#> 126    layer or product                  VIIRS;AVHRR           NA
#> 127    layer or product                        AVHRR           NA
#> 128    layer or product                                        NA
#> 129    layer or product                                        NA
#> 130    layer or product                                        NA
#> 131    layer or product                                    926.10
#> 132    layer or product                                   1000.00
#> 133    layer or product                                   3000.00
#> 134    layer or product                        VIIRS      1000.00
#> 135    layer or product           Landsat;Sentinel-2           NA
#> 136    layer or product                                        NA
#> 137    layer or product                                  12500.00
#> 138    layer or product                                  12500.00
#> 139    layer or product                                        NA
#> 140    layer or product                        MODIS           NA
#> 141    layer or product                                        NA
#> 142    layer or product                        MODIS      1000.00
#> 143    layer or product                                   1000.00
#> 144    layer or product                        AVHRR       500.00
#> 145    layer or product                        MODIS      1000.00
#> 146    layer or product                                    500.00
#> 147    layer or product                        VIIRS      1000.00
#> 148    layer or product                        VIIRS      1000.00
#> 149    layer or product                  MODIS;VIIRS      1000.00
#> 150    layer or product                  MODIS;VIIRS      1000.00
#> 151    layer or product                        VIIRS       222.64
#> 152    layer or product                                        NA
#> 153    layer or product                        VIIRS       500.00
#> 154    layer or product                        VIIRS       500.00
#> 155    layer or product                        MODIS      1000.00
#> 156    layer or product                  GPM or TRMM      1000.00
#> 157    layer or product                                     90.00
#> 158    layer or product                   Sentinel-3           NA
#> 159    layer or product                  Sentinel-5P      7500.00
#> 160    layer or product                                        NA
#> 161    layer or product                   Sentinel-2           NA
#> 162    layer or product                  Sentinel-5P           NA
#> 163    layer or product                                        NA
#> 164    layer or product                                        NA
#> 165    layer or product                                        NA
#> 166    layer or product                                        NA
#> 167    layer or product                                    250.00
#> 168    layer or product                                        NA
#> 169    layer or product                                        NA
#> 170    layer or product                                        NA
#> 171    layer or product                      Landsat        25.00
#> 172    layer or product                                        NA
#> 173    layer or product                                        NA
#> 174    layer or product                                        NA
#> 175    layer or product                                   1000.00
#> 176    layer or product                                   1000.00
#> 177    layer or product                                        NA
#> 178    layer or product                                        NA
#> 179    layer or product                        MODIS       500.00
#> 180    layer or product           Landsat;Sentinel-2           NA
#> 181    layer or product                   Sentinel-2           NA
#> 182    layer or product                         SRTM           NA
#> 183    layer or product                   Sentinel-2           NA
#> 184    layer or product                                        NA
#> 185    layer or product                                        NA
#> 186    layer or product                                        NA
#>     resolution_class period_start period_end          extent
#> 1         not stated           NA         NA multi-continent
#> 2         not stated         2021       2021          global
#> 3         not stated         2013       2018 multi-continent
#> 4         not stated           NA         NA          global
#> 5         not stated           NA         NA          global
#> 6         not stated           NA         NA          global
#> 7         not stated           NA         NA multi-continent
#> 8         not stated           NA         NA          global
#> 9         not stated           NA         NA          global
#> 10        not stated           NA         NA          global
#> 11        not stated           NA         NA          global
#> 12        not stated           NA         NA          global
#> 13        not stated         1950       1950          global
#> 14        not stated           NA         NA          global
#> 15           1-10 km           NA         NA          global
#> 16           1-10 km           NA         NA          global
#> 17        not stated         1996       1996          global
#> 18            >10 km           NA         NA          global
#> 19        not stated           NA         NA multi-continent
#> 20        not stated           NA         NA          global
#> 21        not stated         1901       2018          global
#> 22        not stated         1931       2024          global
#> 23        not stated           NA         NA          global
#> 24           1-10 km         1993       2020          global
#> 25        not stated         1998       2022          global
#> 26        not stated           NA         NA multi-continent
#> 27        not stated           NA         NA multi-continent
#> 28            >10 km         2002       2011          global
#> 29        not stated         2022       2022 multi-continent
#> 30        not stated         1997       1997          global
#> 31            >10 km         2015       2015          global
#> 32        not stated         1859       1859          global
#> 33            >10 km         1906       1994          global
#> 34        not stated         1800       1800          global
#> 35        not stated         1970       1970          global
#> 36            >10 km         1970       1970          global
#> 37        not stated         1986       1991          global
#> 38            >10 km         1948       2014          global
#> 39        not stated         1963       1966          global
#> 40        not stated         1950       1950          global
#> 41            >10 km         2013       2013          global
#> 42            >10 km         1981       1981          global
#> 43        not stated         2003       2003          global
#> 44        not stated         2009       2025          global
#> 45        not stated         1978       1991          global
#> 46            >10 km         2000       2010          global
#> 47        not stated         1991       2000          global
#> 48            >10 km         2011       2015          global
#> 49        100 m-1 km         2018       2018          global
#> 50        not stated         2018       2018          global
#> 51        not stated         2018       2018          global
#> 52            >10 km         2005       2005          global
#> 53        not stated         2023       2025          global
#> 54        not stated         2023       2023          global
#> 55        not stated         2002       2002          global
#> 56        not stated         2023       2024          global
#> 57        not stated         2015       2031          global
#> 58            >10 km         2014       2026          global
#> 59            >10 km         2022       2025          global
#> 60        not stated         2025       2025          global
#> 61           1-10 km         2025       2026          global
#> 62        not stated         2018       2026          global
#> 63          10-100 m         2006       2011          global
#> 64        not stated         2016       2026          global
#> 65        not stated         1950       2026          global
#> 66        100 m-1 km         2025       2025          global
#> 67        100 m-1 km         2019       2019          global
#> 68        not stated         2018       2026          global
#> 69        not stated         2000       2018          global
#> 70        not stated         2018       2021          global
#> 71        not stated         2018       2020          global
#> 72        not stated         1984       2022          global
#> 73        not stated         1984       2022          global
#> 74        not stated         1984       2026          global
#> 75            >10 km         2013       2026          global
#> 76        not stated         2021       2026          global
#> 77        not stated         1999       2024          global
#> 78        not stated         1978       1983          global
#> 79        not stated         1984       2011          global
#> 80        not stated         2019       2025          global
#> 81        not stated         1987       2017          global
#> 82        not stated         2000       2023          global
#> 83        not stated         2018       2023 multi-continent
#> 84           1-10 km         2018       2023          global
#> 85          10-100 m         1985       2018          global
#> 86           1-10 km         1981       2026          global
#> 87        not stated         2017       2017 multi-continent
#> 88        not stated         2023       2023          global
#> 89        not stated         2000       2000          global
#> 90        100 m-1 km         2000       2000          global
#> 91        not stated         2023       2023          global
#> 92          10-100 m         2017       2026          global
#> 93           1-10 km         2001       2024          global
#> 94           1-10 km         2001       2024          global
#> 95        not stated         1950       1950          global
#> 96          10-100 m         2020       2021          global
#> 97          10-100 m         2020       2020          global
#> 98        not stated         2018       2018          global
#> 99        not stated         2011       2011          global
#> 100          1-10 km         1999       2017          global
#> 101       100 m-1 km         2000       2000          global
#> 102       not stated         2014       2014          global
#> 103          1-10 km         2017       2017          global
#> 104       not stated         2023       2023          global
#> 105       not stated         2018       2018          global
#> 106       not stated         2018       2018          global
#> 107       not stated         2023       2026          global
#> 108           >10 km         1985       2026          global
#> 109           >10 km         2022       2025          global
#> 110       not stated         2009       2012          global
#> 111           >10 km         2025       2025          global
#> 112           >10 km         2025       2025          global
#> 113         10-100 m         2021       2021          global
#> 114         10-100 m         2021       2021          global
#> 115         10-100 m         2021       2021          global
#> 116       not stated         2018       2018          global
#> 117       not stated         2026       2026          global
#> 118       not stated         2018       2018          global
#> 119       not stated         1987       2013          global
#> 120       not stated         2002       2012          global
#> 121       not stated         1981       2016          global
#> 122       not stated         2004       2010          global
#> 123       not stated         2013       2017          global
#> 124       not stated         2005       2013          global
#> 125       not stated         1981       2018          global
#> 126       not stated         1978       2018          global
#> 127       not stated         1982       2009          global
#> 128       not stated         2004       2010          global
#> 129       not stated         2003       2016          global
#> 130       not stated         1970       1970          global
#> 131       100 m-1 km         2000       2020          global
#> 132          1-10 km         1999       2020          global
#> 133          1-10 km         2018       2018          global
#> 134          1-10 km         2018       2018 multi-continent
#> 135       not stated         2015       2015          global
#> 136       not stated         2008       2008          global
#> 137           >10 km         2007       2007          global
#> 138           >10 km         2011       2015          global
#> 139       not stated         2026       2026          global
#> 140       not stated         2000       2025          global
#> 141       not stated         2024       2024          global
#> 142          1-10 km         2000       2026          global
#> 143          1-10 km         2002       2026          global
#> 144       100 m-1 km         2002       2026          global
#> 145          1-10 km         2002       2026          global
#> 146       100 m-1 km         2001       2025          global
#> 147          1-10 km         2023       2026          global
#> 148          1-10 km         2012       2026          global
#> 149          1-10 km         2012       2026          global
#> 150          1-10 km         2012       2026          global
#> 151       100 m-1 km         2014       2026          global
#> 152       not stated         1979       2026          global
#> 153       100 m-1 km         2012       2024          global
#> 154       100 m-1 km         2012       2025          global
#> 155          1-10 km         2000       2018          global
#> 156          1-10 km         2007       2019          global
#> 157         10-100 m         2009       2020          global
#> 158       not stated         2016       2016          global
#> 159          1-10 km         2018       2018          global
#> 160       not stated         2018       2018          global
#> 161       not stated         2015       2015          global
#> 162       not stated         2018       2018          global
#> 163       not stated         1960       1991          global
#> 164       not stated         2017       2018          global
#> 165       not stated         1981       1981          global
#> 166       not stated         2017       2050          global
#> 167       100 m-1 km         2010       2010          global
#> 168       not stated           NA         NA          global
#> 169       not stated           NA         NA          global
#> 170       not stated           NA         NA          global
#> 171         10-100 m           NA         NA          global
#> 172       not stated           NA         NA          global
#> 173       not stated           NA         NA          global
#> 174       not stated           NA         NA          global
#> 175          1-10 km         2005       2005          global
#> 176          1-10 km         2001       2019          global
#> 177       not stated         2008       2008          global
#> 178       not stated           NA         NA          global
#> 179       100 m-1 km         2000       2026          global
#> 180       not stated         1984       2022          global
#> 181       not stated         2024       2026          global
#> 182       not stated         2000       2000          global
#> 183       not stated         2024       2024          global
#> 184       not stated           NA         NA          global
#> 185       not stated         1973       1975          global
#> 186       not stated         2011       2026          global
#>                                                                      regions
#> 1                     Africa;Asia;Europe;North America;Oceania;South America
#> 2          Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 3          Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 4          Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 5          Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 6          Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 7                               Antarctica;Asia;Europe;North America;Oceania
#> 8          Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 9          Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 10         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 11         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 12         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 13         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 14         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 15         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 16         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 17         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 18         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 19                                          Africa;Asia;Europe;North America
#> 20         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 21         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 22         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 23         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 24         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 25         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 26                                   Asia;Europe;North America;South America
#> 27  Africa;Antarctica;Asia;Europe;North America;Oceania;South America;oceans
#> 28         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 29                                          Africa;Asia;Europe;North America
#> 30         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 31         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 32         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 33         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 34         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 35         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 36         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 37         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 38         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 39         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 40         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 41         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 42         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 43         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 44         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 45         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 46         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 47         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 48         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 49         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 50         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 51         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 52         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 53         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 54         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 55         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 56         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 57         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 58         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 59         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 60         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 61         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 62         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 63         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 64         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 65         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 66         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 67         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 68         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 69         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 70         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 71         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 72         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 73         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 74         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 75         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 76         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 77         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 78         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 79         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 80         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 81         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 82         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 83                                          Africa;Asia;Europe;North America
#> 84         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 85         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 86         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 87                    Africa;Asia;Europe;North America;Oceania;South America
#> 88         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 89         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 90         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 91         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 92         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 93         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 94         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 95         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 96         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 97         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 98         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 99         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 100        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 101        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 102        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 103        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 104        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 105        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 106        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 107        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 108        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 109        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 110        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 111        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 112        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 113        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 114        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 115        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 116        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 117        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 118        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 119        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 120        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 121        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 122        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 123        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 124        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 125        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 126        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 127        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 128        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 129        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 130        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 131        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 132        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 133        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 134                                         Africa;Asia;Europe;North America
#> 135        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 136        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 137        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 138        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 139        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 140        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 141        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 142        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 143        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 144        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 145        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 146        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 147        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 148        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 149        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 150        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 151        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 152        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 153        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 154        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 155        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 156        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 157        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 158        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 159        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 160        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 161        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 162        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 163        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 164        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 165        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 166        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 167        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 168        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 169        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 170        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 171        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 172        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 173        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 174        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 175        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 176        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 177        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 178        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 179        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 180        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 181        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 182        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 183        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 184        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 185        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 186        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#>     region_basis      west    south      east   north        licence_class
#> 1    coordinates -121.6224 -37.4290  148.1520 70.6167       CC BY-NC (any)
#> 2    coordinates -176.6000 -54.8000  178.9000 72.7800          CC BY (any)
#> 3    coordinates   28.0586 -90.0000  -54.0000 90.0000          CC BY (any)
#> 4    coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 5    coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 6    coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 7    coordinates  100.0000 -90.0000 -100.0000 90.0000                other
#> 8    coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 9    coordinates -180.0000 -90.0000  180.0000 90.0000 CC0 or public domain
#> 10   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 11   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 12   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 13   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 14   coordinates -180.0000 -60.0000  180.0000 60.0000           not stated
#> 15   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 16   coordinates -180.0000 -60.0000  180.0000 90.0000           not stated
#> 17   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 18   coordinates -180.0000 -62.0000  180.0000 86.0000           not stated
#> 19   coordinates -180.0000  28.0000  180.0000 90.0000                other
#> 20   coordinates -180.0000 -88.9280  180.0000 88.9280          CC BY (any)
#> 21   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 22   coordinates -180.0000 -90.0000  180.0000 90.0000       CC BY-NC (any)
#> 23   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 24   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 25   coordinates -180.0000 -54.8500  180.0000 69.8500           not stated
#> 26   coordinates  119.6094   6.9990  137.1230 55.8183          CC BY (any)
#> 27   coordinates -169.4750 -68.0610  179.1385 76.5808          CC BY (any)
#> 28   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 29   coordinates -180.0000  16.6000  180.0000 61.5000           not stated
#> 30   coordinates -180.0000 -29.2020  180.0000 90.0000           not stated
#> 31   coordinates -180.0000 -85.0440  180.0000 85.0440           not stated
#> 32   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 33   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 34   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 35   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 36   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 37   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 38   coordinates -180.0000 -60.0000  180.0000 90.0000           not stated
#> 39   coordinates -165.9000 -77.8000  180.0000 81.9000           not stated
#> 40   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 41   coordinates -180.0000 -71.0000  180.0000 71.0000           not stated
#> 42   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 43   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 44   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 45   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 46   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 47   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 48   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 49   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 50   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 51   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 52   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 53   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 54   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 55   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 56   coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 57   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 58   coordinates -180.0000 -60.0000  180.0000 60.0000                other
#> 59   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 60   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 61   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 62   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 63   coordinates -180.0000 -90.0000  180.0000 90.0000       CC BY-NC (any)
#> 64   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 65   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 66   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 67   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 68   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 69   coordinates -180.0000 -90.0000  180.0000 90.0000       CC BY-NC (any)
#> 70   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 71   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 72   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 73   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 74   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 75   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 76   coordinates -180.0000 -90.0000  180.0000 90.0000 CC0 or public domain
#> 77   coordinates -180.0000 -90.0000  180.0000 90.0000 CC0 or public domain
#> 78   coordinates -180.0000 -90.0000  180.0000 90.0000 CC0 or public domain
#> 79   coordinates -180.0000 -90.0000  180.0000 90.0000 CC0 or public domain
#> 80   coordinates -180.0000 -51.6000  180.0000 51.6000                other
#> 81   coordinates -180.0000 -90.0000  180.0000 90.0000   other open licence
#> 82   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 83   coordinates -180.0000  14.5700  180.0000 53.5100                other
#> 84   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 85   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 86   coordinates -180.0000 -60.0000  180.0000 60.0000                other
#> 87   coordinates -180.0000 -14.6900  180.0000 71.5670                other
#> 88   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 89   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 90   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 91   coordinates -180.0000 -90.0000  180.0000 90.0000   other open licence
#> 92   coordinates -180.0000 -57.0000  180.0000 84.0000          CC BY (any)
#> 93   coordinates -180.0000 -90.0000  180.0000 90.0000       CC BY-NC (any)
#> 94   coordinates -180.0000 -90.0000  180.0000 90.0000       CC BY-NC (any)
#> 95   coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 96   coordinates -180.0000 -60.0000  180.0000 82.7500          CC BY (any)
#> 97   coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 98   coordinates -180.0000 -56.0000  180.0000 75.0000                other
#> 99   coordinates -180.0000 -79.6400  180.0000 90.0000                other
#> 100  coordinates -180.0000 -59.9955  179.9955 80.0045                other
#> 101  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 102  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 103  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 104  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 105  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 106  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 107  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 108  coordinates -179.8750 -89.8750  179.8750 89.8750                other
#> 109  coordinates -179.9375 -89.9375  179.9375 89.9375                other
#> 110  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 111  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 112  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 113  coordinates -180.0000 -60.0000  180.0000 83.0000          CC BY (any)
#> 114  coordinates -180.0000 -60.0000  180.0000 83.0000          CC BY (any)
#> 115  coordinates -180.0000 -60.0000  180.0000 83.0000          CC BY (any)
#> 116  coordinates -180.0000 -89.0000  180.0000 89.0000                other
#> 117  coordinates -180.0000 -56.0000  180.0000 75.0000          CC BY (any)
#> 118  coordinates -180.0000 -89.0000  180.0000 89.0000                other
#> 119  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 120  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 121  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 122  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 123  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 124  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 125  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 126  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 127  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 128  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 129  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 130  coordinates -180.0000 -74.0000  180.0000 79.9000          CC BY (any)
#> 131  coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 132  coordinates -180.0000 -59.9955  179.9955 80.0045                other
#> 133  coordinates -180.0000 -70.0135  180.0000 70.0135                other
#> 134  coordinates -180.0000  25.0000  180.0000 84.0000                other
#> 135  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 136  coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 137  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 138  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 139  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 140  coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 141  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 142  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 143  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 144  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 145  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 146  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 147  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 148  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 149  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 150  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 151  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 152  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 153  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 154  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 155  coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 156  coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 157  coordinates -180.0000 -84.0000  180.0000 84.0000                other
#> 158  coordinates -180.0000 -85.0000  180.0000 85.0000                other
#> 159  coordinates -180.0000 -85.0000  180.0000 85.0000                other
#> 160  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 161  coordinates -180.0000 -84.0000  180.0000 84.0000                other
#> 162  coordinates -180.0000 -89.0000  180.0000 89.0000                other
#> 163  coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 164  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 165  coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 166  coordinates -180.0000 -90.0000  180.0000 90.0000       CC BY-NC (any)
#> 167  coordinates -180.0000 -60.0000  180.0000 85.0000       CC BY-NC (any)
#> 168  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 169  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 170  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 171  coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 172  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 173  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 174  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 175  coordinates -180.0000 -60.0000  180.0000 90.0000          CC BY (any)
#> 176  coordinates -180.0000 -60.0000  180.0000 90.0000          CC BY (any)
#> 177  coordinates -180.0000 -90.0000  180.0000 90.0000       CC BY-NC (any)
#> 178  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 179  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 180  coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 181  coordinates -179.9342 -60.5241  180.0000 70.3060                other
#> 182  coordinates -180.0000 -56.0001  180.0000 60.0001   other open licence
#> 183  coordinates -180.0000 -90.0000  180.0000 90.0000          CC BY (any)
#> 184  coordinates -180.0000 -90.0000  180.0000 90.0000                other
#> 185  coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#> 186  coordinates -180.0000 -90.0000  180.0000 90.0000           not stated
#>          access_route
#> 1       open download
#> 2       open download
#> 3       open download
#> 4       open download
#> 5       open download
#> 6            see link
#> 7            see link
#> 8       open download
#> 9       open download
#> 10      open download
#> 11      open download
#> 12      open download
#> 13           see link
#> 14           see link
#> 15           see link
#> 16           see link
#> 17           see link
#> 18           see link
#> 19           see link
#> 20      open download
#> 21           see link
#> 22      open download
#> 23      open download
#> 24      open download
#> 25           see link
#> 26      open download
#> 27      open download
#> 28  free registration
#> 29  free registration
#> 30  free registration
#> 31  free registration
#> 32           see link
#> 33           see link
#> 34           see link
#> 35           see link
#> 36  free registration
#> 37  free registration
#> 38  free registration
#> 39           see link
#> 40           see link
#> 41           see link
#> 42           see link
#> 43           see link
#> 44           see link
#> 45           see link
#> 46  free registration
#> 47  free registration
#> 48  free registration
#> 49           see link
#> 50           see link
#> 51           see link
#> 52  free registration
#> 53  free registration
#> 54  free registration
#> 55  free registration
#> 56  free registration
#> 57     cloud platform
#> 58     cloud platform
#> 59     cloud platform
#> 60     cloud platform
#> 61     cloud platform
#> 62     cloud platform
#> 63     cloud platform
#> 64     cloud platform
#> 65     cloud platform
#> 66     cloud platform
#> 67     cloud platform
#> 68     cloud platform
#> 69     cloud platform
#> 70     cloud platform
#> 71     cloud platform
#> 72     cloud platform
#> 73     cloud platform
#> 74     cloud platform
#> 75     cloud platform
#> 76     cloud platform
#> 77     cloud platform
#> 78     cloud platform
#> 79     cloud platform
#> 80     cloud platform
#> 81     cloud platform
#> 82     cloud platform
#> 83     cloud platform
#> 84     cloud platform
#> 85     cloud platform
#> 86     cloud platform
#> 87     cloud platform
#> 88     cloud platform
#> 89     cloud platform
#> 90     cloud platform
#> 91     cloud platform
#> 92     cloud platform
#> 93     cloud platform
#> 94     cloud platform
#> 95     cloud platform
#> 96     cloud platform
#> 97     cloud platform
#> 98     cloud platform
#> 99  free registration
#> 100 free registration
#> 101 free registration
#> 102 free registration
#> 103 free registration
#> 104 free registration
#> 105 free registration
#> 106 free registration
#> 107          see link
#> 108          see link
#> 109          see link
#> 110          see link
#> 111          see link
#> 112          see link
#> 113          see link
#> 114          see link
#> 115          see link
#> 116          see link
#> 117          see link
#> 118          see link
#> 119          see link
#> 120          see link
#> 121          see link
#> 122          see link
#> 123          see link
#> 124          see link
#> 125          see link
#> 126          see link
#> 127          see link
#> 128          see link
#> 129          see link
#> 130          see link
#> 131          see link
#> 132          see link
#> 133          see link
#> 134          see link
#> 135          see link
#> 136          see link
#> 137          see link
#> 138          see link
#> 139          see link
#> 140          see link
#> 141          see link
#> 142          see link
#> 143          see link
#> 144          see link
#> 145          see link
#> 146          see link
#> 147          see link
#> 148          see link
#> 149          see link
#> 150          see link
#> 151          see link
#> 152          see link
#> 153          see link
#> 154          see link
#> 155          see link
#> 156          see link
#> 157          see link
#> 158          see link
#> 159          see link
#> 160          see link
#> 161          see link
#> 162          see link
#> 163          see link
#> 164          see link
#> 165          see link
#> 166          see link
#> 167          see link
#> 168          see link
#> 169          see link
#> 170          see link
#> 171          see link
#> 172          see link
#> 173          see link
#> 174          see link
#> 175          see link
#> 176          see link
#> 177          see link
#> 178          see link
#> 179          see link
#> 180          see link
#> 181          see link
#> 182          see link
#> 183          see link
#> 184          see link
#> 185       web service
#> 186       web service
#>                                                                                 related_paper_dois
#> 1                                                                          10.5194/essd-7-157-2015
#> 2                                                                                                 
#> 3                                                                                                 
#> 4                                                                                                 
#> 5                                                                                                 
#> 6                                                                                                 
#> 7                                                                                                 
#> 8                                                                                                 
#> 9   10.1088/1748-9326/ac80ce;10.5194/acp-2020-732;10.5194/acp-21-4231-2021;10.5194/tc-14-3155-2020
#> 10             10.1016/j.enbuild.2022.112198;10.1038/s41561-021-00859-1;10.3390/geographies2010003
#> 11                              10.1029/2021gl096628;10.1029/2021jd036085;10.1175/jcli-d-20-0970.1
#> 12                                                                         10.1126/science.aaz3658
#> 13                                                                                                
#> 14                                                                                                
#> 15                                                                                                
#> 16                                                                                                
#> 17                                                                                                
#> 18                                                                                                
#> 19                                                                                                
#> 20                                                                                                
#> 21                                                                                                
#> 22                                                                                                
#> 23                                                                                                
#> 24                                                                                                
#> 25                                                                                                
#> 26                                                                                                
#> 27                                                                                                
#> 28                                                                                                
#> 29                                                                                                
#> 30                                                                                                
#> 31                                                                                                
#> 32                                                                                                
#> 33                                                                                                
#> 34                                                                                                
#> 35                                                                                                
#> 36                                                                                                
#> 37                                                                                                
#> 38                                                                                                
#> 39                                                                                                
#> 40                                                                                                
#> 41                                                                                                
#> 42                                                                                                
#> 43                                                                                                
#> 44                                                                                                
#> 45                                                                                                
#> 46                                                                                                
#> 47                                                                                                
#> 48                                                                                                
#> 49                                                                                                
#> 50                                                                                                
#> 51                                                                                                
#> 52                                                                                                
#> 53                                                                                                
#> 54                                                                                                
#> 55                                                                                                
#> 56                                                                                                
#> 57                                                                                                
#> 58                                                                                                
#> 59                                                                                                
#> 60                                                                                                
#> 61                                                                                                
#> 62                                                                                                
#> 63                                                                                                
#> 64                                                                            10.1029/2008jd011115
#> 65                                                                                                
#> 66                                                                                                
#> 67                                                                    10.1016/j.oneear.2020.08.016
#> 68                                                                                                
#> 69                                                                                                
#> 70                                                                                                
#> 71                                                                                                
#> 72                                                                                                
#> 73                                                                                                
#> 74                                                                                                
#> 75                                                                                                
#> 76                                                                                                
#> 77                                                                                                
#> 78                                                                                                
#> 79                                                                                                
#> 80                                                                                                
#> 81                                                                                                
#> 82                                                                                                
#> 83                                                                                                
#> 84                                                                                                
#> 85                                                                                                
#> 86                                                                                                
#> 87                                                                                                
#> 88                                                                                                
#> 89                                                                                                
#> 90                                                                                                
#> 91                                                                                                
#> 92                                                                                                
#> 93                                                                                                
#> 94                                                                                                
#> 95                                                                     10.5194/egusphere-2022-1513
#> 96                                                                                                
#> 97                                                                                                
#> 98                                                                                                
#> 99                                                                                                
#> 100                                                                                               
#> 101                                                                                               
#> 102                                                                                               
#> 103                                                                                               
#> 104                                                                                               
#> 105                                                                                               
#> 106                                                                                               
#> 107                                                                                               
#> 108                                                                                               
#> 109                                                                                               
#> 110                                                                                               
#> 111                                                                                               
#> 112                                                                                               
#> 113                                                                                               
#> 114                                                                                               
#> 115                                                                                               
#> 116                                                                                               
#> 117                                                                                               
#> 118                                                                                               
#> 119                                                                                               
#> 120                                                                                               
#> 121                                                                                               
#> 122                                                                                               
#> 123                                                                                               
#> 124                                                                                               
#> 125                                                                                               
#> 126                                                                                               
#> 127                                                                                               
#> 128                                                                                               
#> 129                                                                                               
#> 130                                                                                               
#> 131                                                                                               
#> 132                                                                                               
#> 133                                                                                               
#> 134                                                                                               
#> 135                                                                                               
#> 136                                                                                               
#> 137                                                                                               
#> 138                                                                                               
#> 139                                                                                               
#> 140                                                                                               
#> 141                                                                                               
#> 142                                                                                               
#> 143                                                                                               
#> 144                                                                                               
#> 145                                                                                               
#> 146                                                                                               
#> 147                                                                                               
#> 148                                                                                               
#> 149                                                                                               
#> 150                                                                                               
#> 151                                                                                               
#> 152                                                                                               
#> 153                                                                                               
#> 154                                                                                               
#> 155                                                                                               
#> 156                                                                                               
#> 157                                                                                               
#> 158                                                                                               
#> 159                                                                                               
#> 160                                                                                               
#> 161                                                                                               
#> 162                                                                                               
#> 163                                                                                               
#> 164                                                                                               
#> 165                                                                                               
#> 166                                                                                               
#> 167                                                                                               
#> 168                                                                                               
#> 169                                                                                               
#> 170                                                                                               
#> 171                                                                                               
#> 172                                                                                               
#> 173                                                                                               
#> 174                                                                                               
#> 175                                                                                               
#> 176                                                                                               
#> 177                                                                                               
#> 178                                                                                               
#> 179                                                                                               
#> 180                                                                                               
#> 181                                                                                               
#> 182                                                                                               
#> 183                                                                                               
#> 184                                                                                               
#> 185                                                                                               
#> 186                                                                                               
#>     citations views downloads
#> 1          NA    NA        NA
#> 2          NA    NA        NA
#> 3          NA    NA        NA
#> 4          NA    NA        NA
#> 5           1    NA        NA
#> 6          NA    NA        NA
#> 7          NA    NA        NA
#> 8          NA    NA        NA
#> 9           1    NA        NA
#> 10         NA    NA        NA
#> 11          4    NA        NA
#> 12         14    NA        NA
#> 13         NA    NA        NA
#> 14         NA    NA        NA
#> 15         NA    NA        NA
#> 16         NA    NA        NA
#> 17         NA    NA        NA
#> 18         NA    NA        NA
#> 19         NA     2        NA
#> 20         NA    NA        NA
#> 21          3    NA        NA
#> 22         NA    NA        NA
#> 23          4    NA        NA
#> 24         NA    43        NA
#> 25          3    76        11
#> 26         NA    NA        NA
#> 27         NA    NA        NA
#> 28         NA    NA        NA
#> 29         NA    NA        NA
#> 30         NA    NA        NA
#> 31         NA    NA        NA
#> 32         NA    NA        NA
#> 33         NA    NA        NA
#> 34         NA    NA        NA
#> 35         NA    NA        NA
#> 36         NA    NA        NA
#> 37         NA    NA        NA
#> 38         NA    NA        NA
#> 39         NA    NA        NA
#> 40         NA    NA        NA
#> 41         NA    NA        NA
#> 42         NA    NA        NA
#> 43         NA    NA        NA
#> 44         NA    NA        NA
#> 45         NA    NA        NA
#> 46         NA    NA        NA
#> 47         NA    NA        NA
#> 48         NA    NA        NA
#> 49         NA    NA        NA
#> 50         NA    NA        NA
#> 51         NA    NA        NA
#> 52         NA    NA        NA
#> 53         NA    NA        NA
#> 54         NA    NA        NA
#> 55         NA    NA        NA
#> 56         NA    NA        NA
#> 57         NA    NA        NA
#> 58         NA    NA        NA
#> 59         NA    NA        NA
#> 60         NA    NA        NA
#> 61         NA    NA        NA
#> 62         NA    NA        NA
#> 63         NA    NA        NA
#> 64         NA    NA        NA
#> 65         NA    NA        NA
#> 66         NA    NA        NA
#> 67         NA    NA        NA
#> 68         NA    NA        NA
#> 69         NA    NA        NA
#> 70         NA    NA        NA
#> 71         NA    NA        NA
#> 72         NA    NA        NA
#> 73         NA    NA        NA
#> 74         NA    NA        NA
#> 75         NA    NA        NA
#> 76         NA    NA        NA
#> 77         NA    NA        NA
#> 78         NA    NA        NA
#> 79         NA    NA        NA
#> 80         NA    NA        NA
#> 81         NA    NA        NA
#> 82         NA    NA        NA
#> 83         NA    NA        NA
#> 84         NA    NA        NA
#> 85         NA    NA        NA
#> 86         NA    NA        NA
#> 87         NA    NA        NA
#> 88         NA    NA        NA
#> 89         NA    NA        NA
#> 90         NA    NA        NA
#> 91         NA    NA        NA
#> 92         NA    NA        NA
#> 93         NA    NA        NA
#> 94         NA    NA        NA
#> 95         NA    NA        NA
#> 96         NA    NA        NA
#> 97         NA    NA        NA
#> 98         NA    NA        NA
#> 99         NA    NA        NA
#> 100        NA    NA        NA
#> 101        NA    NA        NA
#> 102        NA    NA        NA
#> 103        NA    NA        NA
#> 104        NA    NA        NA
#> 105        NA    NA        NA
#> 106        NA    NA        NA
#> 107        NA    NA        NA
#> 108        NA    NA        NA
#> 109        NA    NA        NA
#> 110        NA    NA        NA
#> 111        NA    NA        NA
#> 112        NA    NA        NA
#> 113        NA    NA        NA
#> 114        NA    NA        NA
#> 115        NA    NA        NA
#> 116        NA    NA        NA
#> 117        NA    NA        NA
#> 118        NA    NA        NA
#> 119        NA    NA        NA
#> 120        NA    NA        NA
#> 121        NA    NA        NA
#> 122        NA    NA        NA
#> 123        NA    NA        NA
#> 124        NA    NA        NA
#> 125        NA    NA        NA
#> 126        NA    NA        NA
#> 127        NA    NA        NA
#> 128        NA    NA        NA
#> 129        NA    NA        NA
#> 130        NA    NA        NA
#> 131        NA    NA        NA
#> 132        NA    NA        NA
#> 133        NA    NA        NA
#> 134        NA    NA        NA
#> 135        NA    NA        NA
#> 136        NA    NA        NA
#> 137        NA    NA        NA
#> 138        NA    NA        NA
#> 139        NA    NA        NA
#> 140        NA    NA        NA
#> 141        NA    NA        NA
#> 142        NA    NA        NA
#> 143        NA    NA        NA
#> 144        NA    NA        NA
#> 145        NA    NA        NA
#> 146        NA    NA        NA
#> 147        NA    NA        NA
#> 148        NA    NA        NA
#> 149        NA    NA        NA
#> 150        NA    NA        NA
#> 151        NA    NA        NA
#> 152        NA    NA        NA
#> 153        NA    NA        NA
#> 154        NA    NA        NA
#> 155        NA    NA        NA
#> 156        NA    NA        NA
#> 157        NA    NA        NA
#> 158        NA    NA        NA
#> 159        NA    NA        NA
#> 160        NA    NA        NA
#> 161        NA    NA        NA
#> 162        NA    NA        NA
#> 163        NA    NA        NA
#> 164        NA    NA        NA
#> 165        NA    NA        NA
#> 166        NA    NA        NA
#> 167        NA    NA        NA
#> 168        NA    NA        NA
#> 169        NA    NA        NA
#> 170        NA    NA        NA
#> 171        NA    NA        NA
#> 172        NA    NA        NA
#> 173        NA    NA        NA
#> 174        NA    NA        NA
#> 175        NA    NA        NA
#> 176        NA    NA        NA
#> 177        NA    NA        NA
#> 178        NA    NA        NA
#> 179        NA    NA        NA
#> 180        NA    NA        NA
#> 181        NA    NA        NA
#> 182        NA    NA        NA
#> 183        NA    NA        NA
#> 184        NA    NA        NA
#> 185        NA    NA        NA
#> 186        NA    NA        NA
#>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      description
#> 1       (preliminary) Exchanges of carbon, water and energy between the land surface and the atmosphere are monitored by eddy covariance technique at the ecosystem level. Currently, the FLUXNET database contains more than 500 sites registered and up to 250 of them sharing data (Free Fair Use dataset). Many modelling groups use the FLUXNET dataset for evaluating ecosystem model's performances but it requires uninterrupted time series for the meteorological variables used as input. Because original in-situ data often contain gaps, from very short (few hours) up to relatively long (some months), we devel
#> 2                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
#> 3       This dataset provides a global morphometric characterisation of 24 modern (non-buried) asymmetric submarine channels from 15 locations worldwide. Morphometric measurements were performed on bathymetric maps automatically using Python script to support consistency. For each channel, multiple cross-sections were extracted along the thalweg, and a suite of parameters was calculated for each cross-section, including: width, left and right widths, width symmetry, relief, left and right margin relief, relief symmetry, water depth, slope along the thalweg, sinuosity, local sinuosity, straight length 
#> 4       Project: IPCC Assessment Report 5 and Coupled Model Intercomparison Project data sets - These data belong to two projects: 1) to the Assessment Report No 5 of the International Panel on Climate Change (IPCC-AR5) and 2) to the Coupled Model Intercomparison Project No 5 (CMIP5). CMIP5 is executed by the Program for Climate Model Diagnosis and Intercomparison (PCMDI) on behalf of the World Climate Research Programme (WCRP). Most of the data is replicated between the three data nodes at the World Data Centre for Climate (WDCC), the British Atmospheric Data Centre (BADC), and the PCMDI. The project
#> 5       Project: IPCC Assessment Report 5 and Coupled Model Intercomparison Project data sets - These data belong to two projects: 1) to the Assessment Report No 5 of the International Panel on Climate Change (IPCC-AR5) and 2) to the Coupled Model Intercomparison Project No 5 (CMIP5). CMIP5 is executed by the Program for Climate Model Diagnosis and Intercomparison (PCMDI) on behalf of the World Climate Research Programme (WCRP). Most of the data is replicated between the three data nodes at the World Data Centre for Climate (WDCC), the British Atmospheric Data Centre (BADC), and the PCMDI. The project
#> 6   This dataset provides surface wind vectors intended to be used as reference for scatterometer and radiometer wind measurements. The wind vectors are taken from the ERA Interim model and have been corrected in two ways. First a ""neutral wind correction"" is applied to account for atmospheric stratification. Second a ""mass density wind correction"" is applied to account for the relation between wind surface stress and wind speed. The bicorrected winds are called stress-equivalent winds and remove certain systematic differences between NWP model winds and satellite scatterometer and radiometer wind
#> 7                                                                                                                                                                                                                                                                                                                                                                                                      This dataset contains daytime CH4 306mb imagery from the AIRS satellite taken during the HIPPO-2 project. The imagery are in GIF format. The imagery cover the time span from 2009-10-30 19:30:00 to 2009-11-25 19:30:00.
#> 8        Project: Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets - These data have been generated as part of the internationally-coordinated Coupled Model Intercomparison Project Phase 6 (CMIP6; see also GMD Special Issue: http://www.geosci-model-dev.net/special_issue590.html). The simulation data provides a basis for climate research designed to answer fundamental science questions and serves as resource for authors of the Sixth Assessment Report of the Intergovernmental Panel on Climate Change (IPCC-AR6). CMIP6 is a project coordinated by the Working Group on Coupled Modelling (WGCM)
#> 9        Project: Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets - These data have been generated as part of the internationally-coordinated Coupled Model Intercomparison Project Phase 6 (CMIP6; see also GMD Special Issue: http://www.geosci-model-dev.net/special_issue590.html). The simulation data provides a basis for climate research designed to answer fundamental science questions and serves as resource for authors of the Sixth Assessment Report of the Intergovernmental Panel on Climate Change (IPCC-AR6). CMIP6 is a project coordinated by the Working Group on Coupled Modelling (WGCM)
#> 10       Project: Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets - These data have been generated as part of the internationally-coordinated Coupled Model Intercomparison Project Phase 6 (CMIP6; see also GMD Special Issue: http://www.geosci-model-dev.net/special_issue590.html). The simulation data provides a basis for climate research designed to answer fundamental science questions and serves as resource for authors of the Sixth Assessment Report of the Intergovernmental Panel on Climate Change (IPCC-AR6). CMIP6 is a project coordinated by the Working Group on Coupled Modelling (WGCM)
#> 11       Project: Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets - These data have been generated as part of the internationally-coordinated Coupled Model Intercomparison Project Phase 6 (CMIP6; see also GMD Special Issue: http://www.geosci-model-dev.net/special_issue590.html). The simulation data provides a basis for climate research designed to answer fundamental science questions and serves as resource for authors of the Sixth Assessment Report of the Intergovernmental Panel on Climate Change (IPCC-AR6). CMIP6 is a project coordinated by the Working Group on Coupled Modelling (WGCM)
#> 12       Project: Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets - These data have been generated as part of the internationally-coordinated Coupled Model Intercomparison Project Phase 6 (CMIP6; see also GMD Special Issue: http://www.geosci-model-dev.net/special_issue590.html). The simulation data provides a basis for climate research designed to answer fundamental science questions and serves as resource for authors of the Sixth Assessment Report of the Intergovernmental Panel on Climate Change (IPCC-AR6). CMIP6 is a project coordinated by the Working Group on Coupled Modelling (WGCM)
#> 13                                                                                                                                                                                                                                                                                       This product contains the Urban Centres polygon and point layer and the summary statistics of GHS-WUP-BUILT-S multi-temporal (1975-2100) and GHS-WUP-POP multi-temporal (1975-2100) at Urban Centre level. The dataset reports information of individual urban centres identified between 1975 and 2100 and linked spatially over time.
#> 14                                   The 12-month Standardized Precipitation Index (SPI-12) is an indicator used to monitor meteorological drought based on precipitation anomalies over 12-month accumulation periods. SPI-12 serves as a proxy for medium-term impacts, such as reduced stream flow and reservoir storage, and for long-term impacts, such as reduced reservoir and groundwater recharge. The input data for calculating the SPI-12 is CHIRPS (Climate Hazards Group InfraRed Precipitation with Station data) rainfall estimates from rain gauge and satellite observations, version 3.0, baseline 1991-2020.
#> 15                                                                                                                                                                                                   Particulate matter (particulate backscatter coefficient at 443nm, bbp in m^-1 at 4km resolution): The backscatter coefficient bbp represents the fraction of incident light that is scattered backward from its original path by particulate material in the water. The backscattering coefficient gives a good indication of the concentration of suspended organic and inorganic particles (e.g. sediments) in the water.
#> 16                                                                                                                                                                                                                                                                                   Soil Moisture Anomaly (SMA) at 3 arcmin spatial resolution, computed as standardized deviation from a baseline period 1995-2024. The dataset is derived from daily LISFLOOD modelled soil moisture in the top two soil layers, as produced for GloFAS v.4 (see https://data.jrc.ec.europa.eu/dataset/f96b7a19-0133-4105-a879-0536991ca9c5).
#> 17      The NCAR LSM 1.0 is a land surface model developed to examine biogeophysical and biogeochemical land-atmosphere interactions, especially the effects of land surfaces on climate and atmospheric chemistry. It can be run coupled to an atmospheric model or uncoupled, in a stand-alone mode, if an atmospheric forcing is provided. The model runs on a spatial grid that can range from one point to global. The model was designed for coupling to atmospheric numerical models. Consequently, there is a compromise between computational efficiency and the complexity with which the necessary atmospheric, ecolo
#> 18                                                                                                                                                                                                                       This is a dataset of world monthly precipitation data from stations, and the associated monthly gridded analyses, 1851-1989. This dataset also contains a gridded monthly long term climatology and gridded monthly anomalies. In all cases, the grid is a 4 degree latitude by 5 degree longitude grid, from 62 degrees South to 86 degree North latitude and 0 degree to 355 degree East longitude. .
#> 19      This dataset contains water vapor (~6.7 microns) Arctic satellite composite imagery. The Arctic composites are made every three hours (synoptic hour) creating a total of eight images per day. Most input satellite observations included in the composite were procured within 15 minutes of the top of the synoptic hour. No image is more than +/- 50 minutes from the top of the synoptic hour. Geostationary and Polar orbiting satellites used to generate the composite can include: Geostationary Operational Environmental Satellites (GOES) -East and -West, METEOSAT, Meteorological Satellites (MTSAT), FY-
#> 20      DS126.2 represents a dataset implemented and computed by NCAR's Data Support Section, and forms an essential part of efforts undertaken in late 2004, early 2005, to produce an archive of selected segments of ERA-40 on a standard transformation grid. In this case, ERA-40 monthly mean upper air variables on 60 model levels were transformed from either spherical harmonics (surface geopotential, temperature, vertical pressure velocity, vorticity, logarithm of surface pressure, divergence), or a reduced N80 Gaussian grid (specific humidity, ozone mass mixing ratio, cloud liquid water content, cloud
#> 21      HadEX3 is a land-surface dataset of climate extremes indices available on a 1.875 x 1.25 longitude-latitude grid. These 29 indices have been developed by the World Meteorological Organization (WMO) Expert Team on Climate Change Detection and Indices (ETCCDI). Daily precipitation, as well as maximum and minimum temperature observations, are used to calculate these indices at each station. The daily data, as well as indices, have been supplied, quality controlled and combined to make a gridded set of NetCDF files covering 1901-2018 (inclusive). Spatial coverage is determined by the number of sta
#> 22      This is version v3.4.1.2024f of Met Office Hadley Centre's Integrated Surface Database, HadISD. These data are global sub-daily surface meteorological data. The quality controlled variables in this dataset are: temperature, dewpoint temperature, sea-level pressure, wind speed and direction, cloud data (total, low, mid and high level). Past significant weather and precipitation data are also included, but have not been quality controlled, so their quality and completeness cannot be guaranteed. Quality control flags and data values which have been removed during the quality control process are p
#> 23      This dataset contains output from 35 climate model simulations of the warm early Eocene Climatic Optimum (EECO; ∼ 50 million years ago) and corresponding preindustrial reference experiments. The dataset combines global model output from nine coupled climate models (CESM1.2-CAM5, COSMOS-landveg-r2413, GFDL-CM2.1, HadCM3B-M2.1aN, HadCM3BL-M2.1aN, INM-CM4-8, IPSLCM5A2, MIROC4m and NorESM1-F) that have carried out coordinated simulations as part of the Deep-Time Model Intercomparison Project (DeepMIP). Climatological means and time series data of the respective last 100 model years for a total of 
#> 24      The Global Monthly and Seasonal Urban and Land Backscatter Time Series, 1993-2020, is a multi-sensor, multi-decadal, data set of global microwave backscatter, for 1993 to 2020. It assembles data from C-band sensors onboard the European Remote Sensing Satellites (ERS-1 and ERS-2) covering 1993-2000, Advanced Scatterometer (ASCAT) onboard EUMETSAT satellites for 2007-2020, and the Ku-band sensor onboard the QuikSCAT satellite for 1999-2009, onto a common spatial grid (0.05 degree latitude /longitude resolution) and time step (both monthly and seasonal). Data are provided for all land (except hig
#> 25                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              
#> 26                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      Cruise QC flag: B (see further details). The Fair Data Use Statement for SOCAT can be found at hdl:10013/epic.48576.d001
#> 27                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      Cruise QC flag: A (see further details). The Fair Data Use Statement for SOCAT can be found at hdl:10013/epic.48576.d001
#> 28                                                                                                                                                                                                                                                                                                                                                                                                                               These Level-3 Snow Water Equivalent (SWE) data sets contain SWE data and quality assurance flags mapped to Northern and Southern Hemisphere 25 km Equal-Area Scalable Earth Grids (EASE-Grids).
#> 29      ACCLIP_TraceGas_AircraftInSitu_WB57_Data is the in-situ trace gas data collection during the Asian Summer Monsoon Chemical & Climate Impact Project (ACCLIP). Data from the Airborne Carbon Oxide Sulfide Spectrometer (ACOS), Carbon monOxide Measurement from Ames (COMA), Laser Induced Fluorescence - Nitrogen Oxide (LIF-NO), In Situ Airborne Formaldehyde (ISAF), Carbon Oxide Laser Detector 2 (COLD 2), and the NOAA UAS O3 Photometer (UASO3) is featured in this collection. Data collection for this product is complete. ACCLIP is an international, multi-organizational suborbital campaign that aims to 
#> 30      POLARIS_Analysis_ER2_Data is the modeled trajectories and meteorological data along the flight path for the ER-2 aircraft collected during the Photochemistry of Ozone Loss in the Arctic Region in Summer (POLARIS) campaign. Data collection for this product is complete. The POLARIS mission was a joint effort of NASA and NOAA that occurred in 1997 and was designed to expand on the photochemical and transport processes that cause the summer polar decreases in the stratospheric ozone. The POLARIS campaign had the overarching goal of better understanding the change of stratospheric ozone levels from
#> 31      This Level-1C (L1C) product contains calibrated and geolocated brightness temperatures acquired by the Soil Moisture Active Passive (SMAP) radiometer during 6:00 a.m. descending and 6:00 p.m. ascending half-orbit passes. This product is derived from SMAP L-band Level-1B time-ordered brightness temperatures resampled to an Earth-fixed, 36 km Equal-Area Scalable Earth Grid, Version 2.0 (EASE-Grid 2.0) in three projections: global cylindrical, Northern Hemisphere azimuthal, and Southern Hemisphere azimuthal. This L1C product is a gridded version of the SMAP time-ordered Level-1B radiometer bright
#> 32      The Hadley Centre Coupled Model Version 3 was developed from the earlier HadCM2 model. Various improvements were applied to the 19 level atmosphere model and the 20 level ocean model and as a result the model requires no artificial flux adjustments to prevent excessive climate drift. The atmosphere and ocean exchange information once per day, heat and water fluxes being conserved exactly. Momentum fluxes are interpolated between atmosphere and ocean grids so are not conserved precisely, but this non-conservation is not thought to have a significant effect. The main differences from the previou
#> 33      This product is a vertical array summary of statistical analyses (by month in 1 degree versus depth) of temperature data from serial station data in the Japan adjacent seas. The data used are for 1906 to 1994. A screen shows statistics of a month at a level in 11 degrees by 11 degrees in latitude and longitude around the selected point. It includes mean value (upper) and number of samples (lower) in the grid. Maximum and minimum values and standard deviation for the grid indicated by red square are also displayed below the map. The statistical month (12 months) and level (IAPSO levels) are sel
#> 34    The present data set demonstrates the potential of combining observed river discharge information with a climate-driven Water Balance Model in order to develop composite runoff fields which are consistent with observed discharges. Such combined runoff fields preserve the accuracy of the discharge measurements as well as the spatial and temporal distribution of simulated runoff, thereby providing the ""best estimate"" of terrestrial runoff over large domains. The method applied in the preparation of this data set utilizes a gridded river network at 30-minute spatial resolution to represent the ri
#> 35                                                                                                                                                                                                                                                                                                                                                                     The USGS Earth Resources Observation and Science (EROS) Center archive holds data collected by the Landsat suite of satellites, beginning with Landsat 1 in 1972. All Landsat data held in the USGS EROS archive are available for download at no charge.
#> 36      THIRN4IMCH67 is the Nimbus-4 Temperature-Humidity Infrared Radiometer (THIR) data product consisting of daily montages of brightness temperatures measured at 6.7 microns on 70 mm photofacsimile film strips. Daytime and nighttime orbital swaths are displayed in strips, each corresponding to a distance approximately from pole to pole and a width from horizon to horizon. The ground resolution of 22.6 km at nadir decreases as the horizontal distance from the subsatellite track increases. Each film strip is gridded with geographic coordinates and is identified by orbit number, time, and an indicati
#> 37                                                                                                                                                                                                                  Level 3 parameters from HIRS/2 and MSU radiances using the Improved Initialization Inversion (3I) classification retrieval scheme by the Laboratoire de Meteorologie Dynamique (Ecole Polytechnique) averaged over 5 days and mapped on to a 1x1 degree grid. This data was run as part of the NASA TOVS Pathfinder project and designated as Path-B. This dataset contains data from the NOAA-10 satellite.
#> 38    NASA Global Land Data Assimilation System Version 2 (GLDAS-2) has three components: GLDAS-2.0, GLDAS-2.1, and GLDAS-2.2. GLDAS-2.0 is forced entirely with the Princeton meteorological forcing input data and provides a temporally consistent series from 1948 through 2014. GLDAS-2.1 is forced with a combination of model and observation data from 2000 to present. GLDAS-2.2 product suites use data assimilation (DA), whereas the GLDAS-2.0 and GLDAS-2.1 products are ""open-loop"" (i.e., no data assimilation). The choice of forcing data, as well as DA observation source, variable, and scheme, vary for d
#> 39                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  Not provided
#> 40                                                This archived Paleoclimatology Study is available from the NOAA National Centers for Environmental Information (NCEI), under the World Data Service (WDS) for Paleoclimatology. The associated NCEI study type is Paleoclimatology Modeling. The data include parameters of paleoclimatic modeling with a geographic location of Global. The time period coverage is from Unavailable begin date to Unavailable end date in calendar years before present (BP). See metadata information for parameter and study location details. Please cite this study when using the data.
#> 41      The blended Total Precipitable Water (TPW) product is derived from multiple sensors/satellites. The Percentage of TPW normal (PCT), or TPW anomaly, shows the percentage departure of TPW from the NASA Water Vapor Project (NVAP) climatology (1988-1999). The blended products were merged from polar-orbiting and geostationary satellite sensors including legacy AMSU/MHS, SSMIS, GOES Sounders, as well as ATMS from S-NPP, NOAA-20, and GPS TPW. Individual biases of the data sources have been mitigated to produce a more meteorologically significant product. The blended methodology provides seamless glob
#> 42      This archive covers two high resolution sea surface temperature (SST) analysis products developed using an optimum interpolation (OI) technique. The analyses have a spatial grid resolution of 0.25 degree and temporal resolution of 1 day. One product uses Advanced Very High Resolution Radiometer (AVHRR) infrared satellite data, while the other uses satellite data from both AVHRR and the Advanced Microwave Scanning Radiometer from NASA Earth Observing System (AMSR-E). Both products also use sea-ice data, in situ data from ships and buoys, and include a large-scale adjustment of satellite biases 
#> 43                                                                                        GOES Satellite Data - Block 11 (GVAR_B11) - GVAR is the data transmission format used to broadcast environmental data measured by the independent GOES Imager and Sounder instruments. The Block 11 data files contain ancillary instrument data and metadata that may be useful to expert users. All sounder data will be included in Block 11, but not all Block 11's will contain sounder data. As the GVAR data are received by NOAA, the sounder blocks are stripped out and converted into McIDAS AREA format for final archive.
#> 44      The WorldView ESA archive is composed of products acquired by WorldView-1, -2, -3 and -4 satellites and requested by ESA supported projects over their areas of interest around the world Panchromatic, 4-Bands, 8-Bands and SWIR products are part of the offer, with the resolution at Nadir depicted in the table. Band Combination Mission GSD Resolution at Nadir GSD Resolution (20° off nadir) Panchromatic WV-1 50 cm 55 cm WV-2 46 cm 52 cm WV-3 31 cm 34 cm WV-4 31 cm 34 cm 4-Bands WV-2 1.84 m 2.4 m WV-3 1.24 m 1.38 m WV-4 1.24 m 1.38 m 8-Bands WV-2 1.84 m 2.4 m WV-3 1.24 m 1.38 m SWIR WV-3 3.70 m 4.1
#> 45      The purpose of this data set is to provide paleoclimate researchers with a tool for estimating the average seasonal variation in sea-ice concentration in the modern polar oceans and for estimating the modern monthly sea-ice concentration at any given polar oceanic location. It is expected that these data will be compared with paleoclimate data derived from geological proxy measures such as faunal census analyses and stable-isotope analyses. The results can then be used to constrain general circulation models of climate change. This data set represents the results of calculations carried out on
#> 46      Version 07 is the current version of the data set. Older versions will no longer be available and have been superseded by Version 07. All 1C products have a common L1C data structure, simple and generic. Each L1C swath includes scan time, latitude and longitude, scan status, quality, incidence angle, Sun glint angle, and the intercalibrated brightness temperature (Tc). The radiometer data are recalibrated to a common basis so that precipitation products derived from them are consistent. 1CAMSUB contains common calibrated brightness temperature from the AMSU-B passive microwave instrument flown
#> 47      The data presented in this level 2 orbital product are rain rate estimates expressed as mm/hour determined from brightness temperatures (Tbs) obtained from the Special Sensor Microwave/Imager (SSM/I) flown on the US Defense Meteorological Satellite Program (DMSP) F11 mission. Most of the products generated in this data set are based upon the algorithms developed for the 3rd Algorithm Intercomparison Project (AIP-3) of the Global Precipitation Climatology Project (GPCP). Details of these 15 algorithms and development of a quality score which is a measure of confidence in the estimate, along wit
#> 48      Aquarius Level 3 sea surface density standard mapped image data contains gridded 1 degree spatial resolution derived density averaged over daily, 7 day, monthly, and seasonal time scales. This particular data set is the Daily, sea surface density product for version 5.0 of the Aquarius data set, which is the official end of mission public data release from the AQUARIUS/SAC-D mission. Surface density estimates are based on TEOS-10 and derived using retrieved salinity from Aquarius and collocated ancillary SST (Reynolds OI 0.25 degree product). The Aquarius instrument is onboard the AQUARIUS/SAC
#> 49      GCOM-C/SGLI L2 Statistics-Land Surface Reflectance (RS03) (1-Month, 250m) is obtained from the SGLI sensor onboard GCOM-C and produced by the Japan Aerospace Exploration Agency (JAXA). Using the Level 2 atmospheric corrected land surface reflectance tile product as input, BRDF correction is performed for the land surface in clear region using data of multiple days, and the reflectance equivalent to that at nadir view direction is stored in the output product. The region definition and spatial resolutions of the output product are kept the input data. In 1-Month processing, the land surface ref
#> 50      GCOM-C/SGLI L3 Map Atmospheric corrected reflectance (RN11) (1-Month,1/24 deg) dataset is obtained from the SGLI sensor onboard GCOM-C and produced by the Japan Aerospace Exploration Agency (JAXA). GCOM-C is Sun-synchronous sub-recurrent Orbit satelite launched on December 23, 2017, which mounts SGLI and conducts long-term global observations of geophysical variables related to the global climate system across 28 items including aerosol and vegetation over 4 areas of atmosphere, land, ocean, and cryosphere. The data will be used to contribute to higher accuracy of global warming prediction. Th
#> 51      GCOM-C/SGLI L3 Binned Atmospheric corrected reflectance (RN08) (1-Day,1/24 deg) is obtained from the SGLI sensor onboard GCOM-C and produced by the Japan Aerospace Exploration Agency (JAXA). GCOM-C is Sun-synchronous sub-recurrent Orbit satellite launched on December 23, 2017, which mounts SGLI and conducts long-term global observations of geophysical variables related to the global climate system across 28 items including aerosol and vegetation over 4 areas of atmosphere, land, ocean, and cryosphere. The data will be used to contribute to higher accuracy of global warming prediction. The SGLI
#> 52      The TROPESS Chemical Reanalysis SO2 6-Hourly 3-dimensional Product contains vertical concentrations of sulfur dioxide. The data are part of the Tropospheric Chemical Reanalysis v2 (TCR-2) for the period 2005-2021. TCR-2 uses JPL's Multi-mOdel Multi-cOnstituent Chemical (MOMO-Chem) data assimilation framework that simultaneously optimizes both concentrations and emissions of multiple species from multiple satellite sensors. The data files are written in the netCDF version 4 file format, and each file contains a year of data at 6-hourly resolution, and a spatial resolution of 1.125 x 1.125 degre
#> 53    The ""Time-Resolved Observations of Precipitation structure and storm Intensity with a Constellation of Smallsats"" (TROPICS) mission has a goal of providing nearly all-weather observations of three-dimensional temperature and humidity, as well as cloud ice and precipitation horizontal structure, at high temporal resolution to conduct high-value science investigations of tropical cyclones. The mission comprises a constellation of five identical Space Vehicles (SVs) conforming to the 3U form factor and hosting a passive microwave spectrometer payload. Each SV hosts an identical high-performance s
#> 54      The Cross-track Infrared Sounder (CrIS) Level 1B Full Spectral Resolution (FSR) data files contain radiance measurements along with ancillary spacecraft, instrument, and geolocation data of the CrIS instrument on the Joint Polar Satellite System-2 (JPSS-2) platform. This platform is also know as NOAA-21 (National Oceanic and Atmospheric Administration). The IMG product supplements the CrIS Level 1B (L1B) hyperspectral radiance product by providing collocated high-spatial resolution data from the Visible Infrared Imaging Radiometer Suite (VIIRS) imager located on the same platform. VIIRS radian
#> 55      This dataset contains gridded monthly global water storage/height anomalies relative to a time-mean, derived from GRACE and GRACE-FO and processed at JPL using the Mascon approach (RL06.3Mv04). A Coastal Resolution Improvement (CRI) filter has been applied to this data set to reduce signal leakage errors across coastlines. For most land hydrology, oceanographic as well as land-ice applications this is the recommend data set for the analysis of surface mass changes. The data are provided in a single data file in netCDF format, with water storage/height anomalies in equivalent water thickness un
#> 56      This dataset provides Global Navigation Satellite System (GNSS) Radio Occultation (RO) Bending Angle, Refractivity, and Dry Pressure data from the PlanetiQ as contributed by the University Corporation for Atmospheric Research. Each granule represents a single occultation. GNSS RO is a remote sensing technique that measures the refracted radio signals generated by GNSS satellites and viewed through Earth’s limb. Parameters describing the refraction can be used to infer familiar atmospheric variables such as temperature, pressure and water vapor. The RO technique allows for increased global cove
#> 57      The WorldPop project aims to provide detailed and open-access population distribution datasets, built using transparent and peer-reviewed approaches, to facilitate the accurate measurement of the impacts of population growth, for monitoring changes, and for planning interventions. Full details on the methods and datasets used in constructing the data, along with open access publications, are provided on the [WorldPop website](https://www.worldpop.org/). In brief, recent census-based population counts matched to their associated administrative units are disaggregated to ~100x100m grid cells thr
#> 58      Global Satellite Mapping of Precipitation (GSMaP) provides a global hourly rain rate with a 0.1 x 0.1 degree resolution. GSMaP is a product of the Global Precipitation Measurement (GPM) mission, which provides global precipitation observations at three hour intervals. Values are estimated using multi-band passive microwave and infrared radiometers from the GPM Core Observatory satellite and with the assistance of a constellation of other satellites. GPM's precipitation rate retrieval algorithm is based on a radiative transfer model. The gauge-adjusted rate is calculated based on the optimizati
#> 59      The Operational Mercator Ocean biogeochemical global ocean analysis and forecast system at 1/4 degree is providing 10 days of 3D global ocean forecasts updated weekly. The time series is aggregated in time, in order to reach a two full year's time series sliding window. This product includes daily and monthly mean files of biogeochemical parameters (chlorophyll, nitrate, phosphate, silicate, dissolved oxygen, dissolved iron, primary production, phytoplankton, zooplankton, PH, and surface partial pressure of carbon dioxide) over the global ocean. The global ocean output files are displayed with
#> 60      The In Situ TAC is a distributed centre organized around 7 oceanographic regions: the global ocean and the 6 EUROGOOS regional alliances. It involves 14 partners from 11 countries in Europe. It doesn't deploy any observing system and relies on data, exclusively funded by other sources than Copernicus Marine Service. This dataset contains sea surface current observations from High-Frequency (HF) radars. Sea surface currents measured by HF radar are an average over the top 0.3-2.5 m of the water column, depending on the operating central frequency. This dataset provides total velocity components
#> 61      The Global Ocean Colour (Copernicus-GlobColour) dataset is a Bio-Geo-Chemical (BGC) product developed by ACRI-ST. Derived from multiple satellite sources like SeaWiFS, MODIS, and OLCI. It provides a comprehensive range of oceanographic variables, including: Chlorophyll (CHL), Phytoplankton Functional types and sizes (PFT), Primary Production (PP), Suspended Matter (SPM), Secchi Transparency Depth (ZSD), Diffuse Attenuation (KD490), Particulate Backscattering (BBP), Absorption Coefficient (CDM), Reflectance (RRS) and more. This dataset is a global product from the Copernicus Marine Service that
#> 62      ### NRTI/L3_CO This dataset provides near real-time high-resolution imagery of CO concentrations. Carbon monoxide (CO) is an important atmospheric trace gas for understanding tropospheric chemistry. In certain urban areas, it is a major atmospheric pollutant. Main sources of CO are combustion of fossil fuels, biomass burning, and atmospheric oxidation of methane and other hydrocarbons. Whereas fossil fuel combustion is the main source of CO at northern mid-latitudes, the oxidation of isoprene and biomass burning play an important role in the tropics. TROPOMI on the Sentinel 5 Precursor (S5P) s
#> 63      The SRTM Landform dataset provides landform classes created by combining the Continuous Heat-Insolation Load Index (SRTM CHILI) and the multi-scale Topographic Position Index (SRTM mTPI) datasets. It is based on the 30m SRTM DEM (available in EE as USGS/SRTMGL1_003). The Conservation Science Partners (CSP) Ecologically Relevant Geomorphology (ERGo) Datasets, Landforms and Physiography contain detailed, multi-scale data on landforms and physiographic (aka land facet) patterns. Although there are many potential uses of these data, the original purpose for these data was to develop an ecologicall
#> 64                                       The Copernicus Atmosphere Monitoring Service provides the capacity to continuously monitor the composition of the Earth's atmosphere at global and regional scales. The main global near-real-time production system is a data assimilation and forecasting suite providing two 5-day forecasts per day for aerosols and chemical compounds that are part of the chemical scheme. Prior to 2021-07-01 only two parameters were available, 1. Total Aerosol Optical Depth at 550 nm surface 2. Particulate matter d < 25 um surface Note that system:time_start refers to forecast time.
#> 65      ERA5-Land is a reanalysis dataset providing a consistent view of the evolution of land variables over several decades at an enhanced resolution compared to ERA5. ERA5-Land has been produced by replaying the land component of the ECMWF ERA5 climate reanalysis. Reanalysis combines model data with observations from across the world into a globally complete and consistent dataset using the laws of physics. Reanalysis produces data that goes several decades back in time, providing an accurate description of the climate of the past. This dataset includes all 50 variables as available on CDS. ERA5-La
#> 66      This version of the GAUL dataset is simplified at 500m. The administrative boundaries dataset at level 2 (sub-national level) is part of the Global Administrative Unit Layers (GAUL 2025) dataset series which includes information on administrative units for all countries in the world, providing a contribution to the standardization of the spatial dataset representing administrative units. The administrative boundaries at the level 2 dataset distinguishes Districts, Counties, Municipalities and equivalents. The GAUL maintains global layers with a unified coding system at country, first (e.g. dep
#> 67                                                                  The ""Tree Proximate People"" (TPP) is one of the datasets contributing to the development of indicator #13, number of forest-dependent people in extreme poverty, of the Collaborative Partnership on Forests (CPF) Global Core Set of forest-related indicators (GCS). The TPP dataset provides 4 different estimates of tree proximate people (trees outside forests), all of them for the year 2019 with a pixel size of 100 meters at a global level. [Find out more about the dataset.]( https://data.apps.fao.org/catalog/dcat/tree-proximate-people)
#> 68                                                                                                                                                                                                                                                                                                                                             The actual evapotranspiration and interception (ETIa) (dekadal, in mm/day) is the sum of the soil evaporation (E), canopy transpiration (T), and evaporation from rainfall intercepted by leaves (I). The value of each pixel represents the average daily ETIa in a given dekad.
#> 69      The Global Flood Database contains maps of the extent and temporal distribution of 913 flood events occurring between 2000-2018. For more information, see [the associated journal article](https://doi.org/10.1038/s41586-021-03695-w). Flood events were collected from the [Dartmouth Flood Observatory](https://floodobservatory.colorado.edu/) and used to collect MODIS imagery. The selected 913 events are those that were successfully mapped (passed quality control as having significant inundation beyond permanent water) using 12,719 scenes from Terra and Aqua MODIS sensors. Each pixel was classified
#> 70      This product is the sum of the one-sided green leaf area per unit ground area. For data after 2021-11-28, see [the V3 dataset](JAXA/GCOM-C/L3/LAND/LAI/V3). GCOM-C conducts long-term and continuous global observation and data collection to elucidate the mechanism behind fluctuations in radiation budget and carbon cycle needed to make accurate projections regarding future temperature rise. At the same time, cooperating with research institutions having a climate numerical model, it contributes to reduction of errors in temperature rise prediction derived from the climate numerical model and impr
#> 71      This product is the temperature of terrestrial land surface. A newer version [JAXA/GCOM-C/L3/LAND/LST/V3](JAXA_GCOM-C_L3_LAND_LST_V3) is also available for this dataset which uses this [algorithm](https://suzaku.eorc.jaxa.jp/GCOM_C/data/product_std.html) for processing. GCOM-C conducts long-term and continuous global observation and data collection to elucidate the mechanism behind fluctuations in radiation budget and carbon cycle needed to make accurate projections regarding future temperature rise. At the same time, cooperating with research institutions having a climate numerical model, it 
#> 72      This dataset contains maps of the location and temporal distribution of surface water from 1984 to 2021 and provides statistics on the extent and change of those water surfaces. For more information see the associated journal article: [High-resolution mapping of global surface water and its long-term changes](https://www.nature.com/nature/journal/v540/n7633/full/nature20584.html) (Nature, 2016) and the online [Data Users Guide](https://storage.googleapis.com/global-surface-water/downloads_ancillary/DataUsersGuidev2021.pdf). These data were generated using 4,716,475 scenes from Landsat 5, 7, an
#> 73      This dataset contains maps of the location and temporal distribution of surface water from 1984 to 2021 and provides statistics on the extent and change of those water surfaces. For more information see the associated journal article: [High-resolution mapping of global surface water and its long-term changes](https://www.nature.com/nature/journal/v540/n7633/full/nature20584.html) (Nature, 2016) and the online [Data Users Guide](https://storage.googleapis.com/global-surface-water/downloads_ancillary/DataUsersGuidev2021.pdf). These data were generated using 4,716,475 scenes from Landsat 5, 7, an
#> 74      These Landsat Collection 2 Tier 1 Level 2 composites are made from Tier 1 Level 2 orthorectified scenes, and include the SR bands: blue, green, red, nir, swir1, swir2, and thermal. These composites are created from all the scenes in each annual period beginning from the first day of the year and continuing to the last day of the year. All the images from each year are included in the composite, with the most recent pixel as the composite value. Notes: * The code used to create the composites [can be seen here](https://github.com/google/earthengine-catalog/blob/main/pipelines/landsat.py). * Onl
#> 75      This dataset contains atmospherically corrected surface reflectance and land surface temperature derived from the data produced by the Landsat 8 OLI/TIRS sensors. These images contain 5 visible and near-infrared (VNIR) bands and 2 short-wave infrared (SWIR) bands processed to orthorectified surface reflectance, and one thermal infrared (TIR) band processed to orthorectified surface temperature. They also contain intermediate bands used in calculation of the ST products, as well as QA bands. Landsat 8 SR products are created with the Land Surface Reflectance Code (LaSRC). All Collection 2 ST pr
#> 76      Landsat 8 Collection 2 Tier 2 calibrated top-of-atmosphere (TOA) reflectance. Calibration coefficients are extracted from the image metadata. See [Chander et al. (2009)](https://www.sciencedirect.com/science/article/pii/S0034425709000169) for details on the TOA computation. Scenes not meeting Tier 1 criteria during processing are assigned to Tier 2. This includes Systematic terrain (L1GT) and Systematic (L1GS) processed scenes, as well as any L1TP scenes that do not meet the Tier 1 specifications due to significant cloud cover, insufficient ground control, and other factors. Users interested i
#> 77      Landsat 7 Collection 2 Tier 1 and Real-Time data DN values, representing scaled, calibrated at-sensor radiance. Landsat scenes with the highest available data quality are placed into Tier 1 and are considered suitable for time-series processing analysis. Tier 1 includes Level-1 Precision Terrain (L1TP) processed data that have well-characterized radiometry and are inter-calibrated across the different Landsat sensors. The georegistration of Tier 1 scenes will be consistent and within prescribed tolerances [<=12 m root mean square error (RMSE)]. All Tier 1 Landsat data can be considered consist
#> 78      Landsat 3 MSS Collection 2 Tier 1 DN values, representing scaled, calibrated at-sensor radiance. Landsat scenes with the highest available data quality are placed into Tier 1 and are considered suitable for time-series processing analysis. Tier 1 includes Level-1 Precision Terrain (L1TP) processed data that have well-characterized radiometry and are inter-calibrated across the different Landsat sensors. The georegistration of Tier 1 scenes will be consistent and within prescribed tolerances [<=12 m root mean square error (RMSE)]. All Tier 1 Landsat data can be considered consistent and inter-c
#> 79                                                                                                                                                                                                                                                                                                                                         Landsat 5 TM Collection 2 Tier 1 calibrated top-of-atmosphere (TOA) reflectance. Calibration coefficients are extracted from the image metadata. See [Chander et al. (2009)](https://www.sciencedirect.com/science/article/pii/S0034425709000169) for details on the TOA computation.
#> 80      This dataset contains Global Ecosystem Dynamics Investigation (GEDI) Level 4A (L4A) Version 2 predictions of the aboveground biomass density (AGBD; in Mg/ha) and estimates of the prediction standard error within each sampled geolocated laser footprint. In this version, the granules are in sub-orbits. Height metrics from simulated waveforms associated with field estimates of AGBD from multiple regions and plant functional types (PFTs) were compiled to generate a calibration dataset for models representing the combinations of world regions and PFTs (i.e., deciduous broadleaf trees, evergreen bro
#> 81                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      Supplementary visualization layers for [MERIT Hydro](MERIT_Hydro_v1_0_1)
#> 82                                                                                                                                                                                                                                                                                                                                                                 The Normalized Difference Vegetation Index is generated from the Near-IR and Red bands of each scene as (NIR - Red) / (NIR + Red), and ranges in value from -1.0 to 1.0. This product is generated from the MODIS/006/MOD09GA surface reflectance composites.
#> 83  [GOES](https://www.goes.noaa.gov) satellites are geostationary weather satellites run by NOAA. The Fire (HSC) product contains four images: one in the form of a fire mask and the other three with pixel values identifying fire temperature, fire area, and fire radiative power. The ABI L2+ FHS metadata mask assigns a flag to every earth-navigated pixel that indicates its disposition with respect to the FHS algorithm. Operational users who have the lowest tolerance for false alarms should focus on the ""processed"" and ""saturated"" categories (mask codes 10, 11, 30, and 31), but within these categori
#> 84    [GOES](https://www.goes.noaa.gov) satellites are geostationary weather satellites run by NOAA. The Cloud and Moisture Imagery products are all at 2km resolution. Bands 1-6 are reflective. The dimensionless ""reflectance factor"" quantity is normalized by the solar zenith angle. These bands support the characterization of clouds, vegetation, snow/ice, and aerosols. Bands 7-16 are emissive. The brightness temperature at the Top-Of-Atmosphere (TOA) is measured in Kelvin. These bands support the characterization of the surface, clouds, water vapor, ozone, volcanic ash, and dust based on emissive pro
#> 85      This dataset contains annual change information of global impervious surface area from 1985 to 2018 at a 30m resolution. Change from pervious to impervious was determined using a combined approach of supervised classification and temporal consistency checking. Impervious pixels are defined as above 50% impervious. The year of the transition (from pervious to impervious) can be identified from the pixel value, ranging from 34 (year: 1985) to 1 (year: 2018). For example, the impervious surface in 1990 can be revealed as the pixel value greater than 29 (see the lookup table). This dataset is temp
#> 86                                                                                                  The Climate Hazards Center Infrared Precipitation with Stations (CHIRPS v3) is a 40+ year, high-resolution quasi-global rainfall dataset. It spans 60°N to 60°S and covers all longitudes, providing data from 1981 to near-present. CHIRPS v3 combines satellite-based thermal infrared rainfall estimates with in-situ station observations to produce a 0.05° gridded rainfall time series over land. This is version 3.0 of the dataset, for more information see [the CHC page](https://www.chc.ucsb.edu/data/chirps3).
#> 87      The Watershed Boundary Dataset (WBD) is a comprehensive aggregated collection of hydrologic unit (HU) data consistent with the national criteria for delineation and resolution. It defines the areal extent of surface water drainage to a point except in coastal or lake front areas where there could be multiple outlets as stated by the [Federal Standards and Procedures for the National Watershed Boundary Dataset](https://pubs.usgs.gov/tm/11/a3). Watershed boundaries are determined solely upon science-based hydrologic principles, not favoring any administrative boundaries or special projects, nor 
#> 88      The geoBoundaries Global Database of Political Administrative Boundaries Database is an online, open license resource of boundaries (i.e., state, county) for every country in the world. Currently 199 total entities are tracked, including all 195 UN member states, Greenland, Taiwan, Niue, and Kosovo. Comprehensive Global Administrative Zones (CGAZ) is a set of global composites for administrative boundaries. Disputed areas are removed and replaced with polygons following US Department of State definitions. It has three boundary levels ADM0, ADM1, and ADM2, clipped to international boundaries (U
#> 89      BasinATLAS is a component of the [HydroATLAS database](https://www.hydrosheds.org/page/hydroatlas), which is a component of [HydroSHEDS](https://www.hydrosheds.org). BasinATLAS provides a standardized compendium of hydro-environmental attribute information for all watersheds of the world at high spatial resolution. This dataset includes data for 56 variables, partitioned into 281 attributes and organized in six categories: hydrology; physiography; climate; land cover & use; soils & geology; and anthropogenic influences (see Table 1 in the HydroATLAS documentation linked below). Watersheds rang
#> 90      HydroSHEDS is a mapping product that provides hydrographic information for regional and global-scale applications in a consistent format. It offers a suite of geo-referenced datasets (vector and raster) at various scales, including river networks, watershed boundaries, drainage directions, and flow accumulations. HydroSHEDS is based on elevation data obtained in 2000 by NASA's Shuttle Radar Topography Mission (SRTM). This dataset provides polygons of nested, hierarchical watersheds, based on 15 arc-seconds (approx. 500 m at the equator) resolution raster data. The watersheds range from level 1
#> 91      The Overture Maps Places theme contains more than 64 million point representations of real-world entities: businesses, schools, hospitals, religious organizations, landmarks, mountain peaks, and much more. Each place record includes location coordinates, names, categories, contact information (websites, social media, emails, phones), brand information, addresses, and operating status. A confidence score indicates the certainty of each place's existence. This dataset is part of the Overture Maps Foundation's collaborative effort to develop interoperable open map data. The data is released month
#> 92      The multiannual wetland typology aggregates the annual wetland typology (`projects/global-wetland-watch/assets/results/annual/v1`) over 3-year and 5-year windows between 2017 and 2025 at 10 m resolution. It represents the maximum wetland extent and the dominant wetland type in each window: a pixel is included if it was mapped as wetland in at least one year, and its class is the most frequent wetland class over those years. In addition to the typology (`mode_class`), further bands describe model confidence and how persistently each pixel was mapped as wetland over the window. Each image covers
#> 93                     Nighttime Land Surface Temperature (LST) are derived from the ~1km MODIS [MOD11A2 v6.1](https://lpdaac.usgs.gov/products/mod11a2v061/) products. The 8-daily composites are converted to degrees Celsius and then gap-filled using the approach outlined in [Weiss et al (2014)](https://doi.org/10.1016/j.isprsjprs.2014.10.001) to eliminate missing data caused by factors such as cloud cover. After gap-filling the data was clipped to thresholds of [-100, 100] to ensure valid values. The gap-filled 8-daily ~1km outputs are then aggregated temporally to produce monthly and annual products.
#> 94                                                                                 This gap-filled Tasseled Cap Wetness (TCW) dataset was created by applying the tasseled-cap equations defined in Lobser and Cohen (2007) to MODIS BRDF-corrected imagery (MCD43B4). The resulting data were gap-filled using the approach outlined in Weiss et al. (2014) to eliminate missing data caused by factors such as cloud cover. After gap-filling the data was clipped to thresholds of [-1, 2] to ensure valid values. The gap-filled 8-daily ~1km outputs are then aggregated temporally to produce monthly and annual products.
#> 95      The World Climate Research Programme's [6th Coupled Model Intercomparison Project (CMIP6)](https://www.wcrp-climate.org/wgcm-cmip/wgcm-cmip6) represents an enormous advance in the quality, detail, and scope of climate modeling. The [Global Downscaled Projections for Climate Impacts Research](https://github.com/ClimateImpactLab/downscaleCMIP6) dataset makes this modeling more applicable to understanding the impacts of changes in the climate on humans and society with two key developments: trend-preserving bias correction and downscaling. In this dataset, the [Climate Impact Lab](https://impactl
#> 96      The European Space Agency (ESA) [WorldCover](https://esa-worldcover.org/en) product provides global land cover maps for the years 2020 and 2021 at 10 meter resolution based on the combination of [Sentinel-1](https://sentinel.esa.int/web/sentinel/missions/sentinel-1) radar data and [Sentinel-2](https://sentinel.esa.int/web/sentinel/missions/sentinel-2) imagery. The discrete classification maps provide 11 classes defined using the Land Cover Classification System (LCCS) developed by the United Nations (UN) Food and Agriculture Organization (FAO). The map images are stored in [cloud-optimized Geo
#> 97      Harmonized Landsat Sentinel-2 (HLS) Version 2.0 provides consistent surface reflectance (SR) and top of atmosphere (TOA) brightness data from the Operational Land Imager (OLI) aboard the joint NASA/USGS Landsat 8 and Landsat 9 satellites and the Multi-Spectral Instrument (MSI) aboard the ESA (European Space Agency) Sentinel-2A, Sentinel-2B, and Sentinel-2C satellites. The combined measurement enables global observations of the land every 2-3 days at 30 meter (m) spatial resolution. The HLS-S30 and HLS-L30 products are gridded to the same resolution and Military Grid Reference System (MGRS) til
#> 98      This Collection provides the Sentinel-3 [Synergy Level-2 10-Day Surface Reflectance and NDVI](https://sentinels.copernicus.eu/web/sentinel/user-guides/sentinel-3-synergy/product-types/level-2-vg1-v10) products, which are SPOT VEGETATION Continuity Products similar to those obtained from the [VEGETATION instrument](https://docs.terrascope.be/#/Satellites/SPOT-VGT/MissionInstruments) onboard the SPOT-4 and SPOT-5 satellites. The primary variables are a maximum Normalized Difference Vegetation Index (NDVI) composite, which is derived from ground reflectance during a 10-day window, and four surfac
#> 99                                                                                                                                                                    Synthetic Aperture Radar (SAR) data from the Copernicus Contributing Missions (CCM) provide high-resolution radar imagery, unaffected by weather conditions or daylight. These datasets support Copernicus services in land and marine monitoring, change detection, emergency management, and geophysical observation. With its all-weather, day-and-night imaging capability, SAR is a vital source of spatial information for operational applications.
#> 100                                                                                                                                                                                                                                                                                                                                                                                                                                               Provides long-term statistics (minimum, mean, median, maximum) of the 10-daily NDVI at global scale in the spatial resolution of about 1 km over the period from 1999 to 2017.
#> 101     The MODIS Terra MOD15A2H Version 6.1 product provides an 8-day composite of Leaf Area Index (LAI) and Fraction of Photosynthetically Active Radiation (FPAR) at 500 m spatial resolution. The dataset is generated by selecting the best available pixel from all Terra MODIS acquisitions within the 8-day compositing period. LAI represents the one-sided green leaf area per unit ground area in broadleaf canopies and half the total needle surface area per unit ground area in coniferous canopies. FPAR describes the fraction of incoming photosynthetically active radiation (400-700 nm) absorbed by the gre
#> 102     This collection offers Sentinel-1 Level-1 Single Look Complex (SLC) products captured in Wave Mode (WV). Level-1 SLC products are images in the slant range by azimuth imaging plane, in the image plane of satellite data acquisition. Each image pixel is represented by a complex (I and Q) magnitude value and therefore contains both amplitude and phase information. Each I and Q value is 16 bits per pixel. The processing for all SLC products results in a single look in each dimension using the full available signal bandwidth. The imagery is geo-referenced using orbit and attitude data from the sate
#> 103                                                                                                                                                                                                                                                                                                                                                                                                                                                                  This Collection provides Sentinel-3 SLSTR Level-2 Water Surface Temperature products containing data on sea surface temperature measurements on a 1km grid.
#> 104                                                                                                                                                                                                                                                                                                                                                                                                                                                   This Collection provides Sentinel-3 SRAL Level-2 Land Altimetry Sea Ice products, which contains estimations of the radar freeboard over the Arctic and Antarctic sea ice.
#> 105                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     This Collection provides Sentinel-5P Level-1 RA BD8 products, which contains Earth radiance spectra for spectral band 8.
#> 106                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 This Collection provides Sentinel-5P Level-2 CH4 products, which contains high-resolution imagery of methane concentrations.
#> 107                                                                                                                                                                                                                                                                                                                                                                                                                                                                                Analyzed Winds are computed using optimal interpolation. The wind derived products and fluxes are computed based on COREv3.0 bulk algorithms.
#> 108     This product corresponds to a L4 time series of monthly global reconstructed surface ocean pCO2, air-sea fluxes of CO2, pH, total alkalinity, dissolved inorganic carbon, saturation state with respect to calcite and aragonite, and associated uncertainties on a 0.25° x 0.25° regular grid. The product is obtained from an ensemble-based forward feed neural network approach mapping situ data for surface ocean fugacity (SOCAT data base, Bakker et al. 2016, https://www.socat.info/) and sea surface salinity, temperature, sea surface height, chlorophyll a, mixed layer depth and atmospheric CO2 mole fra
#> 109     For the Global Ocean - The product contains hourly Level-4 sea surface wind and stress fields at 0.125 degrees horizontal spatial resolution. Scatterometer observations for Metop-B and Metop-C ASCAT and their collocated European Centre for Medium-Range Weather Forecasts (ECMWF) operational model variables are used to calculate temporally-averaged difference fields. These fields are used to correct for persistent biases in hourly ECMWF operational model fields. The product provides stress-equivalent wind and stress variables as well as their divergence and curl. The applied bias corrections, th
#> 110     Thermospheric density and crosswind data products derived from GOCE data. latest baseline _0200 The GOCE+ Air Density and Wind Retrieval using GOCE Data project produced a dataset of thermospheric density and crosswind data products which were derived from ion thruster activation data from GOCE telemetry. The data was combined with the mission's accelerometer and star camera data products. The products provide data continuity and extend the accelerometer-derived thermosphere density data sets from the CHAMP and GRACE missions. The resulting density and wind observations are made available in t
#> 111     GOSAT-GW/AMSR3 L3 Total Precipitable Water (EG, 25 km, 1-Day) dataset is obtained from the AMSR3 sensor onboard GOSAT-GW and produced by the Japan Aerospace Exploration Agency (JAXA).GOSAT-GW was launched by the H-IIA Launch Vehicle No. 50 (H-IIA 50) at 01:33 a.m. on Jun 29th, 2025 (Japan Standard Time, JST). GOSAT-GW equipped with AMSR3 takes measurements at multiple microwave frequencies and multiple polarizations of weak electromagnetic waves in the microwave band radiated from the Earth’s surface and the atmosphere. AMSR3 has swath of 1535 km and 11 microwave bands. The observation data wi
#> 112     GOSAT-GW/AMSR3 L3 Total Precipitable Water (PS, 10 km, 1-Month) dataset is obtained from the AMSR3 sensor onboard GOSAT-GW and produced by the Japan Aerospace Exploration Agency (JAXA).GOSAT-GW was launched by the H-IIA Launch Vehicle No. 50 (H-IIA 50) at 01:33 a.m. on Jun 29th, 2025 (Japan Standard Time, JST). GOSAT-GW equipped with AMSR3 takes measurements at multiple microwave frequencies and multiple polarizations of weak electromagnetic waves in the microwave band radiated from the Earth’s surface and the atmosphere. AMSR3 has swath of 1535 km and 11 microwave bands. The observation data 
#> 113                                                                                                                                                                                                                                                                                                                                                                            The ESA WorldCover Sentinel-2 yearly SWIR median composite is released per 1 x 1 degree tile. They are composed of a yearly median of the B11 and B12 20m SWIR bands. This offers additional information for the mapping of water and vegetation.
#> 114                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     The ESA WorldCover Sentinel-2 RGBNIR median composite is released per 1 x 1 degree tile.
#> 115                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    3 bands, VV median, VH median, VH/VV median, Radiometric Terrain Corrected SAR Backscatter, power scaled.
#> 116                                                                                                                                                                                                                                                                              Contains binned Level-2 Sulfur Dioxide (SO2) vertical column products using COvariance-Based Retrieval Algorithm (COBRA) retrievals. The L3 binning algorithm weighs individual pixels with the overlap area of the pixel and the Level-3 grid cell. The weighing and count vectors are used to apply this weighted average consistently, see .
#> 117     IPERLITE Level-2A products are top of canopy (TOC) reflectance hyperspectral products from the IPERLITE in‑orbit demonstration mission, intended to support downstream processing and experimentation (e.g., STAC/openEO integration). Data are collected by the CSIMBA instrument and provide hyperspectral observations at 20 m ground sampling distance with 133 bands spanning 450–900 nm. **Disclaimer – Data quality (Version 1)** *IPERLITE is an in-orbit demonstration (IOD) mission, and the Level-2A V1 products are released with known radiometric limitations, particularly in the less sensitive 650–900 
#> 118                                                                                                                                                                                                                                                                                                                                    Contains binned Level-2 TROPOMI NO2 retrievals using CAMS a-priori for Europe. The L3 binning algorithm weighs individual pixels with the overlap area of the pixel and the Level-3 grid cell. The weighing and count vectors are used to apply this weighted average consistently, see .
#> 119                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            CLIMATE APPLICATIONS: Ocean Fluxes, Validation Of Ocean Modelling
#> 120                                       GOMOS AERGOM extinction profile record. CLIMATE APPLICATIONS: reduction in uncertainty of the quantitative role of aerosols in climate forcing; validate and improve the capability of climate simulation models and reanalyses to represent aerosol effects; monitoring volcanic ash and forecasting its dispersion for aviation; polar stratospheric clouds. OFFICIAL CITATION: dx.doi.org/10.3390/rs8050421 (Popp, et al., Development, Production and Evaluation of Aerosol Climate Data Records from European Satellite Observations (Aerosol_cci), Remote Sensing, 8, 421, 2016)
#> 121     NOAA Climate Data Record (CDR) of Leaf Area Index (LAI) and Fraction of Absorbed Photosynthetically Active Radiation (FAPAR), Version 4. CLIMATE APPLICATIONS: - Evaluating vegetation stress - Forecasting agricultural yields - Forestry and crop management - Carbon cycle modeling. OFFICIAL CITATION: Martin Claverie, Eric Vermote, Chris Justice, Ivan Csiszar, Jeff Eidenshink, Ranga Myneni, Frederic Baret, Ed Masuoka, Robert Wolfe and NOAA CDR Program (2014): NOAA Climate Data Record (CDR) of Leaf Area Index and Fraction of Absorbed Photosynthetically Active Radiation (LAI/FAPAR), Version 4. [indi
#> 122                                                                         CLAAS. CLIMATE APPLICATIONS: Climate research, NMHSs, government agencies, private and public sector WCRP ACPC initiative, FP7 EURO-4M. OFFICIAL CITATION: Stengel et al. 2013: CLAAS: CM SAF CLoud property dAtAset using SEVIRI - Edition 1 - Hourly / Daily Means, Pentad Means, Monthly Means / Monthly Mean Diurnal Cycle / Monthly Histograms. Satellite Application Facility on Climate Monitoring. http://dx.doi.org/10.5676/EUM_SAF_CM/CLAAS/V001. publication reference: Stengel et al. 2013: http://dx.doi.org/10.5194/acpd-13-26451-2013
#> 123                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     CLIMATE APPLICATIONS: Climate change, surface hydrologic modeling, biogeochemical cycling, water supply and availability
#> 124                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               POLDER3 Aerosol Properties L3 (Monthly). CLIMATE APPLICATIONS:
#> 125                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   CLIMATE APPLICATIONS: Product is used for assimilation into NWP models for global and regional reanalysis.
#> 126                                                                                                                                                                                                                                                                     CLIMATE APPLICATIONS: - Cryospheric applications involving the monitoring of snow and sea ice albedo (e.g. validation of snow/ice albedo parameterizations in climate models). - Global and regional climate change studies. - Monitoring and analysis of the earths radiation budget. - Validation of regional and global climate models (e.g. ECHAM5).
#> 127                                                           CLARA-A1. CLIMATE APPLICATIONS: global cloud climatologies climate research (monitoring and modelling), NMHSs & government agencies. OFFICIAL CITATION: Karlsson et al. 2012: CM SAF cLouds, Albedo and Radiation dataset from AVHRR data - Edition 1 - Monthly Means / Daily Means / Pentad Means / Monthly Histograms. Satellite Application Facility on Climate Monitoring. DOI:10.5676/EUM_SAF_CM/CLARA_AVHRR/V001. http://dx.doi.org/10.5676/EUM_SAF_CM/CLARA_AVHRR/V001 publication reference: Karlsson et al. 2013: http://doi.org/10.5194/acpd-13-935-2013
#> 128     CLAAS 1. CLIMATE APPLICATIONS: Study of small, regional, and large scale cloud processes at temporal scales of hours to years Climate research, NMHSs, government agencies, private & public sector WCRP ACPC initiative, FP7 EURO-4M. OFFICIAL CITATION: Stengel et al. 2013: CLAAS: CM SAF CLoud property dAtAset using SEVIRI - Edition 1 - Hourly / Daily Means, Pentad Means, Monthly Means / Monthly Mean Diurnal Cycle / Monthly Histograms. Satellite Application Facility on Climate Monitoring. http://dx.doi.org/10.5676/EUM_SAF_CM/CLAAS/V001. publication reference: Stengel et al. 2013: http://dx.doi.org
#> 129     NOAA Climate Data Record (CDR) of Solar Spectral Irradiance (SSI), NRLSSI Version 2. CLIMATE APPLICATIONS: Solar spectral irradiance is of broad use to industrial, scientific, and government applications including renewable energy, water resources, hydrology, atmospheric chemistry, global climate models, stratospheric and stratospheric-climate models, and community radiative transfer models. OFFICIAL CITATION: Odele Coddington, Judith Lean, Doug Lindholm, Peter Pilewskie, and Martin Snow and NOAA CDR Program (2015): NOAA Climate Data Record (CDR) of Solar Spectral Irradiance (SSI), Version 2. 
#> 130                                            Seamounts are isolated elevations in the seafloor with circular or elliptical plans, comparatively steep slopes, and relatively small summit area (Menard, 1964). The vertical gravity gradient (VGG), which is the curvature of the ocean surface topography derived from satellite altimeter measurements, has been used to map the global distribution of seamounts (Kim & Wessel, 2011). We used the latest grid of VGG to update and refine the global seamount catalog; we identified 19325 new seamounts, expanding a previously published catalog having 24643 seamounts.
#> 131     This dataset represents the Census data source used to produce the GPW v4.11 populations estimates. Pixels that have the same value reflect the same data source, most often a country or territory. [General Documentation](https://sedac.ciesin.columbia.edu/data/set/gpw-v4-national-identifier-grid-rev11/docs) The Gridded Population of World Version 4 (GPWv4), Revision 11 models the distribution of global human population for the years 2000, 2005, 2010, 2015, and 2020 on 30 arc-second (approximately 1 km) grid cells. Population is distributed to cells using proportional allocation of population fr
#> 132                                                                                                                                                                                                                                                                                                                                                                                                                             Equivalent to Gross Primary Production (GPP). Every 10-days estimates are available at global scale in the spatial resolution of about 1 km and with the temporal extent from 1999 to June 2020.
#> 133                                                                                                                                                                                                                                     Provides a statistical overview of the land surface temperature daily cycle for each 10-day compositing period and every geostationary sensor image pixel. The minimum, median and maximum LST are calculated for each of the 24 hours of the day. The data are available at global scale in the spatial resolution of about 3 km and cover the period from January 2018 to the present.
#> 134                                                                                                                                                                                                                                                                                                                                             Provides for Northern Hemisphere daily maps of the fraction of snow cover on ground (also in forested areas) per pixel in percentage (0% to 100%). The data is available in near real time with a pixel spacing of about 1 km and with the temporal extent from 2018 to present.
#> 135     The Sentinel-2 mission is a land monitoring constellation of two satellites that provide high resolution optical imagery and provide continuity for the current SPOT and Landsat missions. The mission provides a global coverage of the Earth's land surface every 10 days with one satellite and 5 days with 2 satellites, making the data of great use in on-going studies. The satellites are equipped with the state-of-the-art MSI (Multispectral Imager) instrument, that offers high-resolution optical imagery. Products are a compilation of elementary granules of fixed size, within a single orbit. A granu
#> 136                                                                                                                            The Advanced Microwave Sounding Unit-A (AMSU-A) is a 15-channel microwave radiometer that is used for measuring global atmospheric temperature profiles and will provide information on atmospheric water in all of its phases (with the exception of small ice particles, which are transparent at microwave frequencies). AMSU-A will provide information even in cloudy conditions. AMSU-A measures Earth radiance at frequencies (in GHz) as listed under the instrument channel information.
#> 137     The prime objective of the Advanced SCATterometer (ASCAT) is to measure wind speed and direction over the oceans, and the main operational application is the assimilation of ocean winds in NWP models. Other operational applications, based on the use of measurements of the backscattering coefficient, are sea ice edge detection and monitoring, monitoring sea ice, snow cover, soil moisture and surface parameters. The product is available from the archive in 2 different spatial resolutions; 25 km and 12.5 km. Note that some of the data are reprocessed. Please refer to the associated product valida
#> 138     This ASCAT Multi-parameter product contains surface wind vectors over ocean and soil moisture index over land. Additionally, the backscatter values involved in the retrieval of the geophysical parameters above are also included, as well as several quality flags to facilitate the use of the data. For NWP users this product is provided in BUFR format. The netCDF version of this product contains Winds ONLY. For users interested in either ASCAT backscatter, wind or soil moisture index data in other formats, please refer to the relevant product entries available for the specific parameters. Finally
#> 139                                                                                                                                                                                                                                                                                                                                                                                                                 FLEX L1 Commissioning – For hosting a limited set of real data that will be made available to the teams of the FLEX Commissioning AO. It contains only a few products and will be targeted to these experts.
#> 140                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              The snow cover duration for the entire hydrological year (SCD).
#> 141     This EarthCARE collection contains the following data products: Level 2a: Single-Instrument Geophysical Products These products are derived from individual instrument data onboard EarthCARE. They provide detailed geophysical parameters and properties specific to each instrument's capabilities for example cloud and aerosol properties derived solely from radar or lidar measurements, offering high-resolution insights into atmospheric phenomena. Level 2b: Synergistic Geophysical Products Level 2b products leverage data from multiple EarthCARE instruments to generate comprehensive, synergistic geop
#> 142     The MOD21A1D dataset is produced daily from daytime Level 2 Gridded (L2G) intermediate LST products at a spatial resolution of 1,000 meters. The L2G process maps the daily MOD21 swath granules onto a sinusoidal MODIS grid and stores all observations falling over a gridded cell for a given day. The MOD21A1 algorithm sorts through these observations for each cell and estimates the final LST value as an average from all observations that are cloud free and have good LST&E accuracies. The daytime average is weighted by the observation coverage for that cell. Only observations having an observation
#> 143     The MYD11A2 V6.1 product provides an average 8-day land surface temperature (LST) in a 1200 x 1200 kilometer grid. Each pixel value in MYD11A2 is a simple average of all the corresponding MYD11A1 LST pixels collected within that 8 day period. The MYD11A2 does a simple averaging of all daily LST values, without any filtering for specific QA bits. Each of the MYD11A2 QA values are set based on what majority of input daily QA values are for any given pixel. The 8 day compositing period was chosen because twice that period is the exact ground track repeat period of the Terra and Aqua platforms. In
#> 144      The MYD13A1 V6.1 product provides a Vegetation Index (VI) value at a per pixel basis. There are two primary vegetation layers. The first is the Normalized Difference Vegetation Index (NDVI) which is referred to as the continuity index to the existing National Oceanic and Atmospheric Administration-Advanced Very High Resolution Radiometer (NOAA-AVHRR) derived NDVI. The second vegetation layer is the Enhanced Vegetation Index (EVI) that minimizes canopy background variations and maintains sensitivity over dense vegetation conditions. The EVI also uses the blue band to remove residual atmosphere
#> 145     The Aqua Moderate Resolution Imaging Spectroradiometer (MODIS) Vegetation Indices (MYD13A3) Version 6.1 data are provided monthly at 1 kilometer (km) spatial resolution as a gridded Level 3 product in the sinusoidal projection. In generating this monthly product, the algorithm ingests all the MYD13A2 products that overlap the month and employs a weighted temporal average. Documentation: * [User's Guide](https://lpdaac.usgs.gov/documents/621/MOD13_User_Guide_V61.pdf) * [Algorithm Theoretical Basis Document (ATBD)](https://lpdaac.usgs.gov/documents/104/MOD13_ATBD.pdf) * [General Documentation](h
#> 146                                                                                                                                                                                                                                             The MYD17A3HGF V6.1 product provides information about annual Gross and Net Primary Productivity (GPP and NPP) at 500m pixel resolution. Annual NPP is derived from the sum of all 8-day Net Photosynthesis(PSN) products (MYD17A2H) from the given year. The PSN value is the difference of the Gross Primary Productivity (GPP) and the Maintenance Respiration (MR) (GPP-MR).
#> 147     The NASA/NOAA NOAA-21 (JPSS-2) Visible Infrared Imaging Radiometer Suite (VIIRS) Bidirectional Reflectance Distribution Function (BRDF) and Albedo (BRDF/Albedo) Version 2 product provides albedo estimates at 1000 meter (1 km) resolution. The VJ243MA3 product is produced daily using 16 days of VIIRS data and is weighted temporally to the ninth day. It provides both directional hemispherical reflectance (black-sky albedo) at local solar noon and bihemispherical reflectance (white-sky albedo) for the nine VIIRS moderate resolution bands (M1-M5, M7-M8, M10-M11) and three broadbands (vis, nir, and 
#> 148     The Visible Infrared Imaging Radiometer Suite (VIIRS) daily surface reflectance (VNP09GA) product provides an estimate of land surface reflectance from the Suomi National Polar-Orbiting Partnership (S-NPP) VIIRS sensor. Data are provided for three imagery bands (I1, I2, I3) at nominal 500 meter resolution (~463 meter) and nine moderate-resolution bands (M1, M2, M3, M4, M5, M7, M8, M10, M11) at nominal 1 kilometer (~926 meter) resolution. The 500 meter and 1 kilometer datasets are derived through resampling the native 375 meter and 750 meter VIIRS resolutions, respectively, in the L2 input prod
#> 149     The NASA Suomi National Polar-Orbiting Partnership (Suomi NPP) Visible Infrared Imaging Radiometer Suite (VIIRS) Land Surface Temperature and Emissivity (LST&E) Day Version 1 product (VNP21A1D) is compiled daily from daytime Level 2 Gridded (L2G) intermediate products. The L2G process maps the daily VNP21 swath granules onto a sinusoidal MODIS grid and stores all observations overlapping a gridded cell for a given day. The VNP21A1 algorithm sorts through all these observations for each cell and estimates the final LST value as an average from all cloud-free observations that have good LST accu
#> 150     The NASA Suomi National Polar-Orbiting Partnership (Suomi NPP) Visible Infrared Imaging Radiometer Suite (VIIRS) Land Surface Temperature and Emissivity (LST&E) Night Version 1 product (VNP21A1N) is compiled daily from nighttime Level 2 Gridded (L2G) intermediate products. The L2G process maps the daily VNP21 swath granules onto a sinusoidal MODIS grid and stores all observations overlapping a gridded cell for a given night. The VNP21A1 algorithm sorts through all these observations for each cell and estimates the final LST value as an average from all cloud-free observations that have good LS
#> 151     This dataset contains gridded daily Normalized Difference Vegetation Index (NDVI) derived from the NOAA Climate Data Record (CDR) of Visible Infrared Imaging Radiometer Suite (VIIRS) Surface Reflectance. The data record spans from 2014 onward using data from NOAA polar orbiting satellites. The data are projected on a 0.05 degree x 0.05 degree global grid. This dataset is one of the Land Surface CDR products produced by the NASA Goddard Space Flight Center (GSFC) and the University of Maryland (UMD). Known issues with this dataset include: - TIMEOFDAY variable contains values that are too large
#> 152     The National Centers for Environmental Prediction (NCEP) Climate Forecast System (CFS) is a fully coupled model representing the interaction between the Earth's atmosphere, oceans, land, and sea ice. CFS was developed at the Environmental Modeling Center (EMC) at NCEP. The operational CFS was upgraded to version 2 (CFSv2) on March 30, 2011. Forecasts are initialized four times per day (0000, 0600, 1200, and 1800 UTC). This is the same model that was used to create the NCEP Climate Forecast System Reanalysis (CFSR), and the purpose of the CFSv2 dataset is to extend CFSR. We ingest only a subset
#> 153     The Suomi National Polar-Orbiting Partnership (Suomi NPP) NASA Visible Infrared Imaging Radiometer Suite (VIIRS) Bidirectional Reflectance Distribution Function (BRDF) and Albedo Quality (VNP43IA2) Version 1 product provides BRDF and Albedo quality at 500m resolution. The VNP43IA2 product is produced daily using 16 days of VIIRS data and is weighted temporally to the ninth day, which is reflected in the file name. The VNP43IA2 product provides information regarding band quality and days of valid observation within a 16-day period for the VIIRS imagery bands. The VNP43 data products are designe
#> 154     The Suomi National Polar-orbiting Partnership (SNPP) Visible Infrared Imaging Radiometer Suite (VIIRS) supports a Day-Night Band (DNB) sensor that provides global daily measurements of nocturnal visible and near-infrared (NIR) light that are suitable for Earth system science and applications. The VIIRS DNB's ultra-sensitivity in lowlight conditions enables us to generate a new set of science-quality nighttime products that manifest substantial improvements in sensor resolution and calibration when compared to the previous era of Defense Meteorological Satellite Program/Operational Linescan Sys
#> 155     Long-term MODIS LST day-time and night-time differences at 1 km based on the 2000-2017 time series Derived using the [data.table package and quantile function in R](https://gitlab.com/openlandmap/global-layers/tree/master/input_layers/MOD11A2). For more info about the MODIS LST product see [this page](https://lpdaac.usgs.gov/products/mod11a2v006/). Antarctica is not included. To access and visualize maps outside of Earth Engine, use [this page](https://opengeohub.org/about-openlandmap). If you discover a bug, artifact or inconsistency in the LandGIS maps or if you have a question please use th
#> 156   Monthly precipitation in mm at 1 km resolution based on [SM2RAIN-ASCAT 2007-2018](https://doi.org/10.5281/zenodo.2615278), IMERG, CHELSA Climate, and WorldClim. [Downscaled to 1 km resolution using gdalwarp](https://gitlab.com/openlandmap/global-layers/tree/master/input_layers/clim1km) (cubic splines) and an average between [WorldClim](https://www.worldclim.org/data/worldclim21.html), [CHELSA Climate](https://chelsa-climate.org/), and [IMERG monthly product](https://gpm.nasa.gov/data/imerg) (see, e.g, ""3B-MO-L.GIS.IMERG.20180601.V05B.tif""). 3x higher weight is given to the SM2RAIN-ASCAT data s
#> 157     The RapidEye Level 3A Ortho Tile, both Visual (in natural colour) and Analytic (multispectral), full archive and new tasking products are available as part of Planet imagery offer. The RapidEye Ortho Tile product (L3A) is radiometric, sensor and geometrically corrected (by using DEMs with a post spacing of between 30 and 90 meters) and aligned to a cartographic map projection. Ground Control Points (GCPs) are used in the creation of every image and the accuracy of the product will vary from region to region based on available GCPs. Product Components and Format: • Image File – GeoTIFF file tha
#> 158                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  Sentinel 3 imagery captured by SLSTR sensor
#> 159                                                                                                                                                                                                                                                                                                                                                  This Collection provides Sentinel-5P Level-2 CH4 products, which contains high-resolution imagery of methane concentrations. Sentinel-5P has daily global coverage and a GSD of around 7.5km at the equator. The default resolution in openEO is higher to avoid data loss.
#> 160                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        Model of mantle conductivity, core-mantle interaction
#> 161                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  The Sentinel-2 CWC corresponds to the Canopy Water Content.
#> 162                                                                                                                                                                                                                                                                                                                                    Contains binned Level-2 TROPOMI NO2 retrievals using CAMS a-priori for Europe. The L3 binning algorithm weighs individual pixels with the overlap area of the pixel and the Level-3 grid cell. The weighing and count vectors are used to apply this weighted average consistently, see .
#> 163     WorldClim V1 Bioclim provides bioclimatic variables that are derived from the monthly temperature and rainfall in order to generate more biologically meaningful values. The bioclimatic variables represent annual trends (e.g., mean annual temperature, annual precipitation), seasonality (e.g., annual range in temperature and precipitation), and extreme or limiting environmental factors (e.g., temperature of the coldest and warmest month, and precipitation of the wet and dry quarters). The bands scheme follows that of ANUCLIM, except that for temperature seasonality the standard deviation was use
#> 164     This dataset contains column-average dry-air mole fractions of atmospheric carbon dioxide (CO2), derived from the TANSAT satellite, using the University of Leicester Full-Physics Retrieval Algorithm (UoL-FP, also known as OCFP). This dataset is also referred to as CO2_TAN_OCFP. This version of the dataset provides data globally over land. For further information on the dataset, please see the linked documentation.Initially this dataset contains data from the period from March 2017 to May 2018, delivered as part of the GHG_cci Climate Research Data Package 7. Additional time periods may be deli
#> 165                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             CHELSA Climatologies Projections
#> 166     This data collection, originally published on the Oceans Futures platform, is designed to provide early warning about future conflict over marine fisheries under climate change through chronic risk analysis. Fisheries conflict is a dispute over access to a fisheries resource, broadly defined. That conflict can be non-violent or violent. It can involve individual actors (e.g., fisherfolk), entire fishing communities, fishing vessels active at sea, enforcement actors (e.g., marine park rangers or Coast Guards acting on anti-illegal fishing patrols), or even militaries (e.g., naval vessels). Conf
#> 167                                                                                                                                                                                                                                                                                                                                                       A fully standardized and global multivariate product of different terrain features to support many large-scale research applications. The product is based on the digital elevation model products of global 250 m GMTED2010. From https://www.earthenv.org/topography
#> 168                                                                                                                                                                                                                                                                                                                                                                                                                                                                                Update frequency: every 6 hours • Forecasts: 0-360 (every 6 hours) • Provider: [ECMWF](https://www.ecmwf.int/en/forecasts/datasets/open-data)
#> 169                                                                                                                                                                                                                                                                                                                                                                                                                                                                                Update frequency: every 6 hours • Forecasts: 0-360 (every 6 hours) • Provider: [ECMWF](https://www.ecmwf.int/en/forecasts/datasets/open-data)
#> 170                                                                                                                                                                                                                                                                                                                                                                                                                                                                                Update frequency: every 6 hours • Forecasts: 0-360 (every 6 hours) • Provider: [ECMWF](https://www.ecmwf.int/en/forecasts/datasets/open-data)
#> 171                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                Landsat Fractional Cover percentile 25 metre, 100km tile, Australian Albers Equal Area projection (EPSG:3577)
#> 172                                                                                                                                                                                                                                                                                                                                                                                                                                                         Update frequency: every 6 hours • Forecasts: 0-120 (every 1 hour), 120-384 (every 3 hours) • Provider: [NOAA / GFS](https://www.nco.ncep.noaa.gov/pmb/products/gfs/)
#> 173                                                                                                                                                                                                                                                                                                                                                                                                                                                         Update frequency: every 6 hours • Forecasts: 0-120 (every 1 hour), 120-384 (every 3 hours) • Provider: [NOAA / GFS](https://www.nco.ncep.noaa.gov/pmb/products/gfs/)
#> 174                                                                                                                                                                                                                                                                                                                                                                                                                                                   Update frequency: every 6 hours • Forecasts: 0-120 (every 1 hour), 120-384 (every 3 hours) • Provider: [NOAA / GFS Wave](https://www.nco.ncep.noaa.gov/pmb/products/wave/)
#> 175                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             SPECTRE: 1_13 Livestock wet biomass. Provided by University of Helsinki, Luomus. Scale: 1 km x 1 km. Coordinate systems: WGS-84.
#> 176                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  SPECTRE: 2_2 Forest loss trend. Provided by University of Helsinki, Luomus. Scale: 1 km x 1 km. Coordinate systems: WGS-84.
#> 177                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              Maxar Open Data
#> 178                                                                                                                                                                                                                                                                                                                                                                                                                                           Update frequency: every 3 hours • Forecasts: 0-48 (every 1 hour), 48-114 (every 3 hours) • Provider: [Météo-France / ARPEGE](https://portail-api.meteofrance.fr/web/en/api/ARPEGE)
#> 179                                                                      The MOD09GQ/MYD09GQ Version 6.1 product provides an estimate of the surface spectral reflectance of Terra/Aqua Moderate Resolution Imaging Spectroradiometer (MODIS) 250 meter (m) bands 1 and 2, corrected for atmospheric conditions such as gasses, aerosols, and Rayleigh scattering. Along with the 250 m surface reflectance bands are the Quality Assurance (QA) layer and five observation layers. This product is intended to be used in conjunction with the quality and viewing geometry information of the 500 m product (MOD09GA/MYD09GA).
#> 180     The Earth Timelapse dataset provides a four-decade visual record of planetary change spanning from 1984 to 2022. Synthesized by Google from petabytes of spaceborne observations acquired by NASA/USGS Landsat missions (Landsat 4, 5, 7, 8, and 9) and ESA's Copernicus Sentinel-2 constellation, the dataset is offered as annual mosaics for visual interpretation. The annual mosaics are globally complete, gap-filled, and water-masked visual basemaps that power the public Google Earth Timelapse interactive viewer. Pre-1999 observation voids are smoothly reconstructed using pixel-wise temporal linear re
#> 181                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 Sentinel-2 Yearly Mosaics V4
#> 182                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                HGT SRTM DTM provided by ESA.
#> 183                                                                                                                                                                                                                                                                                                                                                                                        Chip-level SSL4EO-S12 DINO ViT-S/16 embeddings from sentinel2-quarterly-mosaics-v7 (native-CRS stack). Parquet objects live under s3://ei-ssl4eo-embeddings/ssl4eo_quarterly_embeddings_v7/. Temporary collection id; may be renamed.
#> 184                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              USGS 3DEP Lidar
#> 185                                                                                                                                                                                                                                                                        Der WMS-Dienst beinhaltet alle rechtskräftigen Bebauungspläne und Satzungen der Gemeinde Künzell. Der Dienst basiert auf Daten, die in das Format XPlanung (Version 6.0) transformiert wurden.:Datensatz zu „BPL, Nr. 006, Gehrenberg, Ursprung, Bebauung“ der Gemeinde Künzell. Die Daten wurden in das Format XPLANUNG (Version 6.0) transformiert.
#> 186                                                                                                                                                                                                                The plan area is limited as follows: Rathenaustraße, Hindenburgstraße, the railway facilities of the underground and long-distance railway, Carl-Cohn-Straße, Alsterdorfer Damm. (District of Hamburg-Nord, district 407). The area of the amendment concerns the industrial areas designated in the planned area of the current Alsterdorf 8 development plan to the north and south of Alsterdorfer Straße.
#>     in_biodiversity_catalogue year_flag core
#> 1                       FALSE           TRUE
#> 2                       FALSE           TRUE
#> 3                       FALSE           TRUE
#> 4                       FALSE           TRUE
#> 5                       FALSE           TRUE
#> 6                       FALSE           TRUE
#> 7                       FALSE           TRUE
#> 8                       FALSE           TRUE
#> 9                       FALSE           TRUE
#> 10                      FALSE           TRUE
#> 11                      FALSE           TRUE
#> 12                      FALSE           TRUE
#> 13                      FALSE           TRUE
#> 14                      FALSE           TRUE
#> 15                      FALSE           TRUE
#> 16                      FALSE           TRUE
#> 17                       TRUE           TRUE
#> 18                      FALSE           TRUE
#> 19                      FALSE           TRUE
#> 20                      FALSE           TRUE
#> 21                      FALSE           TRUE
#> 22                      FALSE           TRUE
#> 23                      FALSE           TRUE
#> 24                      FALSE           TRUE
#> 25                      FALSE           TRUE
#> 26                      FALSE           TRUE
#> 27                      FALSE           TRUE
#> 28                      FALSE           TRUE
#> 29                      FALSE           TRUE
#> 30                      FALSE           TRUE
#> 31                      FALSE           TRUE
#> 32                      FALSE           TRUE
#> 33                      FALSE           TRUE
#> 34                      FALSE           TRUE
#> 35                      FALSE           TRUE
#> 36                      FALSE           TRUE
#> 37                      FALSE           TRUE
#> 38                      FALSE           TRUE
#> 39                      FALSE           TRUE
#> 40                      FALSE           TRUE
#> 41                      FALSE           TRUE
#> 42                      FALSE           TRUE
#> 43                      FALSE           TRUE
#> 44                      FALSE           TRUE
#> 45                      FALSE           TRUE
#> 46                      FALSE           TRUE
#> 47                      FALSE           TRUE
#> 48                      FALSE           TRUE
#> 49                      FALSE           TRUE
#> 50                      FALSE           TRUE
#> 51                      FALSE           TRUE
#> 52                      FALSE           TRUE
#> 53                      FALSE           TRUE
#> 54                      FALSE           TRUE
#> 55                      FALSE           TRUE
#> 56                      FALSE           TRUE
#> 57                      FALSE           TRUE
#> 58                      FALSE           TRUE
#> 59                      FALSE           TRUE
#> 60                      FALSE           TRUE
#> 61                      FALSE           TRUE
#> 62                      FALSE           TRUE
#> 63                      FALSE           TRUE
#> 64                      FALSE           TRUE
#> 65                      FALSE           TRUE
#> 66                      FALSE           TRUE
#> 67                      FALSE           TRUE
#> 68                      FALSE           TRUE
#> 69                      FALSE           TRUE
#> 70                      FALSE           TRUE
#> 71                      FALSE           TRUE
#> 72                      FALSE           TRUE
#> 73                      FALSE           TRUE
#> 74                      FALSE           TRUE
#> 75                      FALSE           TRUE
#> 76                      FALSE           TRUE
#> 77                      FALSE           TRUE
#> 78                      FALSE           TRUE
#> 79                      FALSE           TRUE
#> 80                      FALSE           TRUE
#> 81                      FALSE           TRUE
#> 82                      FALSE           TRUE
#> 83                      FALSE           TRUE
#> 84                      FALSE           TRUE
#> 85                      FALSE           TRUE
#> 86                      FALSE           TRUE
#> 87                      FALSE           TRUE
#> 88                      FALSE           TRUE
#> 89                      FALSE           TRUE
#> 90                      FALSE           TRUE
#> 91                      FALSE           TRUE
#> 92                      FALSE           TRUE
#> 93                      FALSE           TRUE
#> 94                      FALSE           TRUE
#> 95                      FALSE           TRUE
#> 96                      FALSE           TRUE
#> 97                      FALSE           TRUE
#> 98                      FALSE           TRUE
#> 99                      FALSE           TRUE
#> 100                     FALSE           TRUE
#> 101                     FALSE           TRUE
#> 102                     FALSE           TRUE
#> 103                     FALSE           TRUE
#> 104                     FALSE           TRUE
#> 105                     FALSE           TRUE
#> 106                     FALSE           TRUE
#> 107                     FALSE           TRUE
#> 108                     FALSE           TRUE
#> 109                     FALSE           TRUE
#> 110                     FALSE           TRUE
#> 111                     FALSE           TRUE
#> 112                     FALSE           TRUE
#> 113                     FALSE           TRUE
#> 114                     FALSE           TRUE
#> 115                     FALSE           TRUE
#> 116                     FALSE           TRUE
#> 117                     FALSE           TRUE
#> 118                     FALSE           TRUE
#> 119                     FALSE           TRUE
#> 120                     FALSE           TRUE
#> 121                     FALSE           TRUE
#> 122                     FALSE           TRUE
#> 123                     FALSE           TRUE
#> 124                     FALSE           TRUE
#> 125                     FALSE           TRUE
#> 126                     FALSE           TRUE
#> 127                     FALSE           TRUE
#> 128                     FALSE           TRUE
#> 129                     FALSE           TRUE
#> 130                     FALSE           TRUE
#> 131                     FALSE           TRUE
#> 132                     FALSE           TRUE
#> 133                     FALSE           TRUE
#> 134                     FALSE           TRUE
#> 135                     FALSE           TRUE
#> 136                     FALSE           TRUE
#> 137                     FALSE           TRUE
#> 138                     FALSE           TRUE
#> 139                     FALSE           TRUE
#> 140                     FALSE           TRUE
#> 141                     FALSE           TRUE
#> 142                     FALSE           TRUE
#> 143                     FALSE           TRUE
#> 144                     FALSE           TRUE
#> 145                     FALSE           TRUE
#> 146                     FALSE           TRUE
#> 147                     FALSE           TRUE
#> 148                     FALSE           TRUE
#> 149                     FALSE           TRUE
#> 150                     FALSE           TRUE
#> 151                     FALSE           TRUE
#> 152                     FALSE           TRUE
#> 153                     FALSE           TRUE
#> 154                     FALSE           TRUE
#> 155                     FALSE           TRUE
#> 156                     FALSE           TRUE
#> 157                     FALSE           TRUE
#> 158                     FALSE           TRUE
#> 159                     FALSE           TRUE
#> 160                     FALSE           TRUE
#> 161                     FALSE           TRUE
#> 162                     FALSE           TRUE
#> 163                     FALSE           TRUE
#> 164                     FALSE           TRUE
#> 165                     FALSE           TRUE
#> 166                     FALSE           TRUE
#> 167                     FALSE           TRUE
#> 168                     FALSE           TRUE
#> 169                     FALSE           TRUE
#> 170                     FALSE           TRUE
#> 171                     FALSE           TRUE
#> 172                     FALSE           TRUE
#> 173                     FALSE           TRUE
#> 174                     FALSE           TRUE
#> 175                     FALSE           TRUE
#> 176                     FALSE           TRUE
#> 177                     FALSE           TRUE
#> 178                     FALSE           TRUE
#> 179                     FALSE           TRUE
#> 180                     FALSE           TRUE
#> 181                     FALSE           TRUE
#> 182                     FALSE           TRUE
#> 183                     FALSE           TRUE
#> 184                     FALSE           TRUE
#> 185                     FALSE           TRUE
#> 186                     FALSE           TRUE
# open data for a point in the Alps
gd_filter(cat, point = c(10.5, 46.5), open_licence = TRUE)
#>      entry_id
#> 1  GDC0020749
#> 2  GDC0021240
#> 3  GDC0023725
#> 4  GDC0023836
#> 5  GDC0024121
#> 6  GDC0034445
#> 7  GDC0072884
#> 8  GDC0073008
#> 9  GDC0073021
#> 10 GDC0073124
#> 11 GDC0073360
#> 12 GDC0078633
#> 13 GDC0104663
#> 14 GDC0162599
#> 15 GDC0177481
#> 16 GDC0208252
#> 17 GDC0208402
#> 18 GDC0212259
#> 19 GDC0212379
#> 20 GDC0258561
#> 21 GDC0258590
#> 22 GDC0258602
#> 23 GDC0258609
#> 24 GDC0258692
#> 25 GDC0258696
#> 26 GDC0258852
#> 27 GDC0258861
#> 28 GDC0258871
#> 29 GDC0258885
#> 30 GDC0258903
#> 31 GDC0259032
#> 32 GDC0259098
#> 33 GDC0259120
#> 34 GDC0259154
#> 35 GDC0259184
#> 36 GDC0259274
#> 37 GDC0259286
#> 38 GDC0260719
#> 39 GDC0260732
#> 40 GDC0260743
#> 41 GDC0260752
#> 42 GDC0261078
#> 43 GDC0261214
#> 44 GDC0261374
#> 45 GDC0261582
#> 46 GDC0261948
#> 47 GDC0261951
#> 48 GDC0262147
#> 49 GDC0262189
#> 50 GDC0262658
#> 51 GDC0262805
#> 52 GDC0263244
#> 53 GDC0263255
#> 54 GDC0263629
#> 55 GDC0263744
#> 56 GDC0263748
#>                                                                                                              title
#> 1  Meteorological observations during Albrecht Beijling cruise from Brouwershaven to Batavia started at 1849-08-07
#> 2                Meteorological observations during ALFRED cruise from Lombock to Portsmouth started at 1797-10-14
#> 3               Meteorological observations during MALABAR cruise from Table Bay to Spithead started at 1808-02-11
#> 4         Meteorological observations during MERCATOR cruise from Batavia to the Netherlands started at 1852-02-15
#> 5             Meteorological observations during Oud Haarlem cruise from Rammekens to Ceylon started at 1772-12-26
#> 6             Early instrumental time series of global precipitation measurements between 1677-2021, link to files
#> 7                                        IPCC DDC: CNRM-CERFACS CNRM-ESM2-1 model output prepared for CMIP6 CDRMIP
#> 8                                              IPCC DDC: NASA-GISS GISS-E2.1G model output prepared for CMIP6 CMIP
#> 9                                                    IPCC DDC: CCCma CanESM5 model output prepared for CMIP6 C4MIP
#> 10                                              IPCC DDC: NCAR CESM2-FV2 model output prepared for CMIP6 CMIP amip
#> 11                                      IPCC DDC: CCCma CanESM5 model output prepared for CMIP6 ScenarioMIP ssp119
#> 12                           Imperviousness Classified Change 2006-2009 (raster 20 m), Europe, 3-yearly, Apr. 2018
#> 13                                         ERA40 T85 Monthly Mean Analysis Fields on Model Levels, created at NCAR
#> 14                                 Deep-Time Model Intercomparison Project (DeepMIP) Eocene model data version 1.0
#> 15     Crowdsourced earthquake felt reports collected via the LastQuake service (2014 - 2021 + examples from 2022)
#> 16                       IPCC Special Report on Emissions Scenarios (SRES) Emissions Scenarios Dataset Version 1.1
#> 17                                   Global Monthly and Seasonal Urban and Land Backscatter Time Series, 1993-2020
#> 18                          Underway physical oceanography and carbon dioxide measurements during MIRAI cruise […]
#> 19                     Multibeam bathymetry raw data (Kongsberg […] entire dataset) of RV METEOR during cruise […]
#> 20     WorldPop Global Project Population Data (R2025A): Estimated Age and Sex Structures per 100x100m Grid Square
#> 21                                                         Copernicus Global Ocean Bio-Geo-Chemical Forecast - CAR
#> 22                                          Copernicus Global In-situ Observations of Ocean Currents - Radar Total
#> 23         Global Ocean Colour: Bio-Geo-Chemical, L4, from Satellite Observations, Transparency, Multi-Sensor, 4KM
#> 24             FAO GAUL 500m Simplified: Global Administrative Unit Layers 2025, Second-Level Administrative Units
#> 25                                                                                 Tree proximate people (TPP) 1.0
#> 26                                                              USGS Landsat 8 Collection 2 Tier 2 TOA Reflectance
#> 27                                                USGS Landsat 7 Collection 2 Tier 1 and Real-Time data Raw Scenes
#> 28                                                               USGS Landsat 3 MSS Collection 2 Tier 1 Raw Scenes
#> 29                                                           USGS Landsat 5 TM Collection 2 Tier 1 TOA Reflectance
#> 30                                                                 MERIT Hydro: Supplementary Visualization Layers
#> 31                                                          Tsinghua FROM-GLC Year of Change to Impervious Surface
#> 32                             geoBoundaries: Political administrative boundaries at District level (ADM1), v6.0.0
#> 33                                                                                  WWF HydroATLAS Basins Level 09
#> 34                                                                                   Overture Maps - Places: Place
#> 35                                                            Global Wetland Watch Multiannual Wetland Typology v1
#> 36                                   CIL Global Downscaled Projections for Climate Impacts Research (CC-BY-SA-4.0)
#> 37                                                                                                  ESA WorldCover
#> 38                                ESA WorldCover Sentinel-2 yearly SWIR median composite 2021, 20 meter COG format
#> 39                                     ESA WorldCover Sentinel-2 RGBNIR median composite 2021, 10 meter COG format
#> 40                                     ESA WorldCover Sentinel-1 GAMMA0 median composite 2021, 10 meter COG format
#> 41                     IPERLITE L2A top of canopy (TOC) reflectance hyperspectral products, COG format - Version 1
#> 42                                   Global Distribution and Morphology of Small Seamounts (Gevorgian et al. 2023)
#> 43                                GPWv411: National Identifier Grid (Gridded Population of the World Version 4.11)
#> 44                                                                                AMSU-A Level 1B - Metop - Global
#> 45                                                            Global SnowPack - Snow Cover Duration (SCD) - Yearly
#> 46                                     OpenLandMap Long-term Land Surface Temperature Monthly Day-Night Difference
#> 47                                                                               OpenLandMap Precipitation Monthly
#> 48                                                                                  TIMELINE AVHRR L3 Monthly LSTD
#> 49                                                                                      WorldClim BIO Variables V1
#> 50                                                                Numerical weather analysis KENDA-CH1 - Grid data
#> 51                                                                                CHELSA Climatologies Projections
#> 52                                                      SPECTRE: 1_13 Livestock wet biomass, 1 km x 1 km (Paituli)
#> 53                                                           SPECTRE: 2_2 Forest loss trend, 1 km x 1 km (Paituli)
#> 54                                                                                              Earth Timelapse v0
#> 55                                                                                                            SRTM
#> 56                                                                                  SSL4EO Quarterly Embeddings V7
#>                                                                                                                       link
#> 1                                                                                   https://doi.org/10.1594/pangaea.746256
#> 2                                                                                   https://doi.org/10.1594/pangaea.747305
#> 3                                                                                   https://doi.org/10.1594/pangaea.750603
#> 4                                                                                   https://doi.org/10.1594/pangaea.750718
#> 5                                                                                   https://doi.org/10.1594/pangaea.751012
#> 6                                                                                   https://doi.org/10.1594/pangaea.940876
#> 7                                                                              https://doi.org/10.26050/wdcc/ar6.c6cdcece1
#> 8                                                                              https://doi.org/10.26050/wdcc/ar6.c6cmgigeg
#> 9                                                                              https://doi.org/10.26050/wdcc/ar6.c6cmiccce
#> 10                                                                           https://doi.org/10.26050/wdcc/ar6.c6cmnrcesam
#> 11                                                                          https://doi.org/10.26050/wdcc/ar6.c6spccces119
#> 12                                                            https://doi.org/10.2909/62ab826c-9411-4dbf-b516-beb1db681830
#> 13                                                                                        https://doi.org/10.5065/d6st7mw3
#> 14                                                                https://doi.org/10.5285/95aa41439d564756950f89921b6ef215
#> 15                                                                                https://doi.org/10.5880/gfz.2.6.2023.001
#> 16                                                                                      https://doi.org/10.7910/dvn/ciclan
#> 17                                                                                      https://doi.org/10.7910/dvn/e3jj20
#> 18                                                                                  https://doi.org/10.1594/pangaea.866002
#> 19                                                                                  https://doi.org/10.1594/pangaea.993973
#> 20                                                                                   https://doi.org/10.5258/soton/wp00841
#> 21   https://developers.google.com/earth-engine/datasets/catalog/COPERNICUS_MARINE_GLOBAL_ANALYSISFORECAST_BGC_001_028_CAR
#> 22              https://developers.google.com/earth-engine/datasets/catalog/COPERNICUS_MARINE_INSITU_MULTI_4KM_RADAR_TOTAL
#> 23         https://developers.google.com/earth-engine/datasets/catalog/COPERNICUS_MARINE_OC_GLO_BGC_TRANSPARENCY_MULTI_4KM
#> 24                        https://developers.google.com/earth-engine/datasets/catalog/FAO_GAUL_SIMPLIFIED_500m_2025_level2
#> 25                                              https://developers.google.com/earth-engine/datasets/catalog/FAO_SOFO_1_TPP
#> 26                                     https://developers.google.com/earth-engine/datasets/catalog/LANDSAT_LC08_C02_T2_TOA
#> 27                                      https://developers.google.com/earth-engine/datasets/catalog/LANDSAT_LE07_C02_T1_RT
#> 28                                         https://developers.google.com/earth-engine/datasets/catalog/LANDSAT_LM03_C02_T1
#> 29                                     https://developers.google.com/earth-engine/datasets/catalog/LANDSAT_LT05_C02_T1_TOA
#> 30                                  https://developers.google.com/earth-engine/datasets/catalog/MERIT_Hydro_reduced_v1_0_1
#> 31                                  https://developers.google.com/earth-engine/datasets/catalog/Tsinghua_FROM-GLC_GAIA_v10
#> 32                            https://developers.google.com/earth-engine/datasets/catalog/WM_geoLab_geoBoundaries_600_ADM1
#> 33                            https://developers.google.com/earth-engine/datasets/catalog/WWF_HydroATLAS_v1_Basins_level09
#> 34                                  https://developers.google.com/earth-engine/datasets/catalog/overture-maps_places_place
#> 35 https://developers.google.com/earth-engine/datasets/catalog/projects_global-wetland-watch_assets_results_multiannual_v1
#> 36                                                     https://planetarycomputer.microsoft.com/dataset/cil-gdpcir-cc-by-sa
#> 37                                                          https://planetarycomputer.microsoft.com/dataset/esa-worldcover
#> 38                                                                                      https://doi.org/10.71570/3yc7-7r92
#> 39                                                                                      https://doi.org/10.71570/79k4-x482
#> 40                                                                                      https://doi.org/10.71570/c01b-vk61
#> 41                                                                                      https://doi.org/10.71570/gy4d-7390
#> 42                                    https://api.hubocean.earth/api/stac/collections/5c19e0c9-3caa-474c-9c20-b956ff0ab32b
#> 43                             https://earthengine.openeo.org/v1.0/collections/CIESIN/GPWv411/GPW_National_Identifier_Grid
#> 44                                       https://hda.data.destination-earth.eu/stac/v2/collections/EO.EUM.DAT.METOP.AMSUL1
#> 45                                                       https://geoservice.dlr.de/eoc/ogc/stac/v1/collections/GSP_SCD_P1Y
#> 46                          https://earthengine.openeo.org/v1.0/collections/OpenLandMap/CLM/CLM_LST_MOD11A2-DAYNIGHT_M/v01
#> 47                         https://earthengine.openeo.org/v1.0/collections/OpenLandMap/CLM/CLM_PRECIPITATION_SM2RAIN_M/v01
#> 48                                           https://geoservice.dlr.de/eoc/ogc/stac/v1/collections/TIMELINE_AVHRR_P1M_LSTD
#> 49                                                        https://earthengine.openeo.org/v1.0/collections/WORLDCLIM/V1/BIO
#> 50                                https://data.geo.admin.ch/api/stac/v1/collections/ch.meteoschweiz.ogd-analysis-kenda-ch1
#> 51                                                                    https://stac.geobon.org/collections/chelsa-clim-proj
#> 52                      https://paituli.csc.fi/geoserver/ogc/stac/v1/collections/hy_spectre_1_13_livestock_mass_at_paituli
#> 53                         https://paituli.csc.fi/geoserver/ogc/stac/v1/collections/hy_spectre_2_2_forest_trend_at_paituli
#> 54                               https://earthengine.openeo.org/v1.0/collections/projects/ee-earth-timelapse/assets/annual
#> 55                                                                      https://api.stac.teledetection.fr/collections/srtm
#> 56                                                 https://stac.earthgenome.org/collections/ssl4eo_quarterly_embeddings_v7
#>                                             doi
#> 1                        10.1594/pangaea.746256
#> 2                        10.1594/pangaea.747305
#> 3                        10.1594/pangaea.750603
#> 4                        10.1594/pangaea.750718
#> 5                        10.1594/pangaea.751012
#> 6                        10.1594/pangaea.940876
#> 7                   10.26050/wdcc/ar6.c6cdcece1
#> 8                   10.26050/wdcc/ar6.c6cmgigeg
#> 9                   10.26050/wdcc/ar6.c6cmiccce
#> 10                10.26050/wdcc/ar6.c6cmnrcesam
#> 11               10.26050/wdcc/ar6.c6spccces119
#> 12 10.2909/62ab826c-9411-4dbf-b516-beb1db681830
#> 13                             10.5065/d6st7mw3
#> 14     10.5285/95aa41439d564756950f89921b6ef215
#> 15                     10.5880/gfz.2.6.2023.001
#> 16                           10.7910/dvn/ciclan
#> 17                           10.7910/dvn/e3jj20
#> 18                                             
#> 19                                             
#> 20                        10.5258/soton/wp00841
#> 21                                             
#> 22                                             
#> 23                                             
#> 24                                             
#> 25                                             
#> 26                                             
#> 27                                             
#> 28                                             
#> 29                                             
#> 30                                             
#> 31                                             
#> 32                                             
#> 33                                             
#> 34                                             
#> 35                                             
#> 36                                             
#> 37                                             
#> 38                           10.71570/3yc7-7r92
#> 39                           10.71570/79k4-x482
#> 40                           10.71570/c01b-vk61
#> 41                           10.71570/gy4d-7390
#> 42                                             
#> 43                                             
#> 44                                             
#> 45                                             
#> 46                                             
#> 47                                             
#> 48                                             
#> 49                                             
#> 50                                             
#> 51                                             
#> 52                                             
#> 53                                             
#> 54                                             
#> 55                                             
#> 56                                             
#>                                      member_dois n_records record_class
#> 1  10.1594/pangaea.746256;10.1594/pangaea.747290         2      dataset
#> 2                         10.1594/pangaea.747305         1      dataset
#> 3                         10.1594/pangaea.750603         1      dataset
#> 4                         10.1594/pangaea.750718         1      dataset
#> 5                         10.1594/pangaea.751012         1      dataset
#> 6                         10.1594/pangaea.940876         1      dataset
#> 7                    10.26050/wdcc/ar6.c6cdcece1         1      dataset
#> 8                    10.26050/wdcc/ar6.c6cmgigeg         1      dataset
#> 9                    10.26050/wdcc/ar6.c6cmiccce         1      dataset
#> 10                 10.26050/wdcc/ar6.c6cmnrcesam         1      dataset
#> 11                10.26050/wdcc/ar6.c6spccces119         1      dataset
#> 12  10.2909/62ab826c-9411-4dbf-b516-beb1db681830         1      dataset
#> 13                              10.5065/d6st7mw3         2      dataset
#> 14      10.5285/95aa41439d564756950f89921b6ef215         1      dataset
#> 15                      10.5880/gfz.2.6.2023.001         1      dataset
#> 16                            10.7910/dvn/ciclan         2      dataset
#> 17                            10.7910/dvn/e3jj20         2      dataset
#> 18                                                     122       series
#> 19                                                      40       series
#> 20                         10.5258/soton/wp00841         2      dataset
#> 21                                                       2      dataset
#> 22                                                       1      dataset
#> 23                                                       2      dataset
#> 24                                                       1      dataset
#> 25                                                       2      dataset
#> 26                                                       2      dataset
#> 27                                                       2      dataset
#> 28                                                       2      dataset
#> 29                                                       2      dataset
#> 30                                                       2      dataset
#> 31                                                       2      dataset
#> 32                                                       1      dataset
#> 33                                                       1      dataset
#> 34                                                       1      dataset
#> 35                                                       2      dataset
#> 36                                                       1      dataset
#> 37                                                       1      dataset
#> 38                            10.71570/3yc7-7r92         1      dataset
#> 39                            10.71570/79k4-x482         1      dataset
#> 40                            10.71570/c01b-vk61         1      dataset
#> 41                            10.71570/gy4d-7390         1      dataset
#> 42                                                       1      dataset
#> 43                                                       1      dataset
#> 44                                                       1      dataset
#> 45                                                       1      dataset
#> 46                                                       1      dataset
#> 47                                                       1      dataset
#> 48                                                       1      dataset
#> 49                                                       1      dataset
#> 50                                                       1      dataset
#> 51                                                       1      dataset
#> 52                                                       1      dataset
#> 53                                                       1      dataset
#> 54                                                       1      dataset
#> 55                                                       1      dataset
#> 56                                                       1      dataset
#>       source_type                 sources
#> 1      repository                datacite
#> 2      repository                datacite
#> 3      repository                datacite
#> 4      repository                datacite
#> 5      repository                datacite
#> 6      repository                datacite
#> 7      repository                datacite
#> 8      repository                datacite
#> 9      repository                datacite
#> 10     repository                datacite
#> 11     repository                datacite
#> 12     repository                datacite
#> 13     repository            datacite;cmr
#> 14     repository                datacite
#> 15     repository                datacite
#> 16     repository            datacite;cmr
#> 17     repository            datacite;cmr
#> 18     repository                datacite
#> 19     repository                datacite
#> 20 cloud platform earth_engine;stac_index
#> 21 cloud platform earth_engine;stac_index
#> 22 cloud platform            earth_engine
#> 23 cloud platform earth_engine;stac_index
#> 24 cloud platform            earth_engine
#> 25 cloud platform earth_engine;stac_index
#> 26 cloud platform earth_engine;stac_index
#> 27 cloud platform earth_engine;stac_index
#> 28 cloud platform earth_engine;stac_index
#> 29 cloud platform earth_engine;stac_index
#> 30 cloud platform earth_engine;stac_index
#> 31 cloud platform earth_engine;stac_index
#> 32 cloud platform            earth_engine
#> 33 cloud platform            earth_engine
#> 34 cloud platform            earth_engine
#> 35 cloud platform earth_engine;stac_index
#> 36 cloud platform      planetary_computer
#> 37 cloud platform      planetary_computer
#> 38 cloud platform              stac_index
#> 39 cloud platform              stac_index
#> 40 cloud platform              stac_index
#> 41 cloud platform              stac_index
#> 42 cloud platform              stac_index
#> 43 cloud platform              stac_index
#> 44 cloud platform              stac_index
#> 45 cloud platform              stac_index
#> 46 cloud platform              stac_index
#> 47 cloud platform              stac_index
#> 48 cloud platform              stac_index
#> 49 cloud platform              stac_index
#> 50 cloud platform              stac_index
#> 51 cloud platform              stac_index
#> 52 cloud platform              stac_index
#> 53 cloud platform              stac_index
#> 54 cloud platform              stac_index
#> 55 cloud platform              stac_index
#> 56 cloud platform              stac_index
#>                                             host
#> 1                                        PANGAEA
#> 2                                        PANGAEA
#> 3                                        PANGAEA
#> 4                                        PANGAEA
#> 5                                        PANGAEA
#> 6                                        PANGAEA
#> 7   World Data Center for Climate (WDCC) at DKRZ
#> 8   World Data Center for Climate (WDCC) at DKRZ
#> 9   World Data Center for Climate (WDCC) at DKRZ
#> 10  World Data Center for Climate (WDCC) at DKRZ
#> 11  World Data Center for Climate (WDCC) at DKRZ
#> 12                   European Environment Agency
#> 13  NSF National Center for Atmospheric Research
#> 14               NERC Environmental Data Service
#> 15                             GFZ Data Services
#> 16                             Harvard Dataverse
#> 17                             Harvard Dataverse
#> 18                                       PANGAEA
#> 19                                       PANGAEA
#> 20                           Google Earth Engine
#> 21                           Google Earth Engine
#> 22                           Google Earth Engine
#> 23                           Google Earth Engine
#> 24                           Google Earth Engine
#> 25                           Google Earth Engine
#> 26                           Google Earth Engine
#> 27                           Google Earth Engine
#> 28                           Google Earth Engine
#> 29                           Google Earth Engine
#> 30                           Google Earth Engine
#> 31                           Google Earth Engine
#> 32                           Google Earth Engine
#> 33                           Google Earth Engine
#> 34                           Google Earth Engine
#> 35                           Google Earth Engine
#> 36                  Microsoft Planetary Computer
#> 37                  Microsoft Planetary Computer
#> 38                           FedEO Clearinghouse
#> 39                                    Terrascope
#> 40                                    Terrascope
#> 41                           FedEO Clearinghouse
#> 42       HUB Ocean´s Ocean Data Platform Catalog
#> 43                  Google Earth Engine (openEO)
#> 44        Destination Earth Data Lake (DEDL) API
#> 45                       EOC EO Products Service
#> 46                  Google Earth Engine (openEO)
#> 47                  Google Earth Engine (openEO)
#> 48                       EOC EO Products Service
#> 49                  Google Earth Engine (openEO)
#> 50                             data.geo.admin.ch
#> 51                             BON in a Box STAC
#> 52                        Paituli STAC (Finland)
#> 53                        Paituli STAC (Finland)
#> 54                  Google Earth Engine (openEO)
#> 55                                  MTD STAC API
#> 56 Earth Genome: Sentinel-2 L2A Temporal Mosaics
#>                     also_listed_in
#> 1                                 
#> 2                                 
#> 3                                 
#> 4                                 
#> 5                                 
#> 6                                 
#> 7                                 
#> 8                                 
#> 9                                 
#> 10                                
#> 11                                
#> 12                                
#> 13 NASA Common Metadata Repository
#> 14                                
#> 15                                
#> 16 NASA Common Metadata Repository
#> 17 NASA Common Metadata Repository
#> 18                                
#> 19                                
#> 20    Google Earth Engine (openEO)
#> 21    Google Earth Engine (openEO)
#> 22                                
#> 23    Google Earth Engine (openEO)
#> 24                                
#> 25    Google Earth Engine (openEO)
#> 26    Google Earth Engine (openEO)
#> 27    Google Earth Engine (openEO)
#> 28    Google Earth Engine (openEO)
#> 29    Google Earth Engine (openEO)
#> 30    Google Earth Engine (openEO)
#> 31    Google Earth Engine (openEO)
#> 32                                
#> 33                                
#> 34                                
#> 35    Google Earth Engine (openEO)
#> 36                                
#> 37                                
#> 38                                
#> 39                                
#> 40                                
#> 41                                
#> 42                                
#> 43                                
#> 44                                
#> 45                                
#> 46                                
#> 47                                
#> 48                                
#> 49                                
#> 50                                
#> 51                                
#> 52                                
#> 53                                
#> 54                                
#> 55                                
#> 56                                
#>                                                                             publisher
#> 1                                                                             PANGAEA
#> 2                                                                             PANGAEA
#> 3                                                                             PANGAEA
#> 4                                                                             PANGAEA
#> 5                                                                             PANGAEA
#> 6                                                                             PANGAEA
#> 7                                        World Data Center for Climate (WDCC) at DKRZ
#> 8                                        World Data Center for Climate (WDCC) at DKRZ
#> 9                                        World Data Center for Climate (WDCC) at DKRZ
#> 10                                       World Data Center for Climate (WDCC) at DKRZ
#> 11                                       World Data Center for Climate (WDCC) at DKRZ
#> 12                                                        European Environment Agency
#> 13                                       NSF National Center for Atmospheric Research
#> 14                                    NERC EDS Centre for Environmental Data Analysis
#> 15                                                                  GFZ Data Services
#> 16                                                                  Harvard Dataverse
#> 17                                                                  Harvard Dataverse
#> 18                                                                            PANGAEA
#> 19                                                                            PANGAEA
#> 20                                                                           WorldPop
#> 21                                                                         Copernicus
#> 22                                                                         Copernicus
#> 23                                                                         Copernicus
#> 24                                                                             FAO UN
#> 25                                          FAO Forestry Division (TPP 500m cropland)
#> 26                                                                        USGS/Google
#> 27                                                                               USGS
#> 28                                                                               USGS
#> 29                                                                        USGS/Google
#> 30                                                 Dai Yamazaki (University of Tokyo)
#> 31                                                                Tsinghua University
#> 32                                                            William and Mary geoLab
#> 33                                                                                WWF
#> 34                                                           Overture Maps Foundation
#> 35                                                               Global Wetland Watch
#> 36                                                                 Climate Impact Lab
#> 37                                                                                ESA
#> 38                                                                                ESA
#> 39                                                                                ESA
#> 40                                                                                ESA
#> 41                                                        European Space Agency (ESA)
#> 42                                       Gevorgian, Sandwell, Yu, Kim & Wessel (2023)
#> 43                                                       Google Earth Engine (openEO)
#> 44 European Organisation for the Exploitation of Meteorological Satellites (EUMETSAT)
#> 45                                                                 DLR/EOC Geoservice
#> 46                                                       Google Earth Engine (openEO)
#> 47                                                       Google Earth Engine (openEO)
#> 48                                                                 DLR/EOC Geoservice
#> 49                                                       Google Earth Engine (openEO)
#> 50                           Federal Office of Meteorology and Climatology MeteoSwiss
#> 51                                                                  BON in a Box STAC
#> 52                                                     University of Helsinki, Luomus
#> 53                                                     University of Helsinki, Luomus
#> 54                                                       Google Earth Engine (openEO)
#> 55                                                                       MTD STAC API
#> 56                                                                        EarthGenome
#>                                           client year
#> 1                             pangaea.repository 2010
#> 2                             pangaea.repository 2010
#> 3                             pangaea.repository 2010
#> 4                             pangaea.repository 2010
#> 5                             pangaea.repository 2010
#> 6                             pangaea.repository 2022
#> 7                                      dkrz.wdcc 2023
#> 8                                      dkrz.wdcc 2023
#> 9                                      dkrz.wdcc 2023
#> 10                                     dkrz.wdcc 2023
#> 11                                     dkrz.wdcc 2023
#> 12                                    europ.data 2018
#> 13                                     ucar.ucar 2005
#> 14                                       bl.nerc 2024
#> 15                                       tib.gfz 2023
#> 16                               gdcc.harvard-dv 2025
#> 17                               gdcc.harvard-dv 2026
#> 18                            pangaea.repository 2016
#> 19                            pangaea.repository 2026
#> 20                           Google Earth Engine   NA
#> 21                           Google Earth Engine   NA
#> 22                           Google Earth Engine   NA
#> 23                           Google Earth Engine   NA
#> 24                           Google Earth Engine   NA
#> 25                           Google Earth Engine   NA
#> 26                           Google Earth Engine   NA
#> 27                           Google Earth Engine   NA
#> 28                           Google Earth Engine   NA
#> 29                           Google Earth Engine   NA
#> 30                           Google Earth Engine   NA
#> 31                           Google Earth Engine   NA
#> 32                           Google Earth Engine   NA
#> 33                           Google Earth Engine   NA
#> 34                           Google Earth Engine   NA
#> 35                           Google Earth Engine   NA
#> 36                  Microsoft Planetary Computer   NA
#> 37                  Microsoft Planetary Computer   NA
#> 38                           FedEO Clearinghouse   NA
#> 39                                    Terrascope   NA
#> 40                                    Terrascope   NA
#> 41                           FedEO Clearinghouse   NA
#> 42       HUB Ocean´s Ocean Data Platform Catalog   NA
#> 43                  Google Earth Engine (openEO)   NA
#> 44        Destination Earth Data Lake (DEDL) API   NA
#> 45                       EOC EO Products Service   NA
#> 46                  Google Earth Engine (openEO)   NA
#> 47                  Google Earth Engine (openEO)   NA
#> 48                       EOC EO Products Service   NA
#> 49                  Google Earth Engine (openEO)   NA
#> 50                             data.geo.admin.ch   NA
#> 51                             BON in a Box STAC   NA
#> 52                        Paituli STAC (Finland)   NA
#> 53                        Paituli STAC (Finland)   NA
#> 54                  Google Earth Engine (openEO)   NA
#> 55                                  MTD STAC API   NA
#> 56 Earth Genome: Sentinel-2 L2A Temporal Mosaics   NA
#>                                                                                                                                                                                                               creators
#> 1                                                                                                     García-Herrera, Ricardo; Können, Gunther P; Wheeler, Dennis A; Prieto, Maria del Rosario; Jones, Philip D et al.
#> 2                                                                                                     García-Herrera, Ricardo; Können, Gunther P; Wheeler, Dennis A; Prieto, Maria del Rosario; Jones, Philip D et al.
#> 3                                                                                                     García-Herrera, Ricardo; Können, Gunther P; Wheeler, Dennis A; Prieto, Maria del Rosario; Jones, Philip D et al.
#> 4                                                                                                     García-Herrera, Ricardo; Können, Gunther P; Wheeler, Dennis A; Prieto, Maria del Rosario; Jones, Philip D et al.
#> 5                                                                                                     García-Herrera, Ricardo; Können, Gunther P; Wheeler, Dennis A; Prieto, Maria del Rosario; Jones, Philip D et al.
#> 6                                                                                                                                                                   Lundstad, Elin; Brugnara, Yuri; Brönnimann, Stefan
#> 7                                                                                                                                                                                                     Seferian, Roland
#> 8                                                                                                                                                                 NASA Goddard Institute For Space Studies (NASA/GISS)
#> 9                                                                                                                Swart, Neil Cameron; Cole, Jason N.S.; Kharin, Viatcheslav V.; Lazare, Mike; Scinocca, John F. et al.
#> 10                                                                                                                                                                                                 Danabasoglu, Gokhan
#> 11                                                                                                               Swart, Neil Cameron; Cole, Jason N.S.; Kharin, Viatcheslav V.; Lazare, Mike; Scinocca, John F. et al.
#> 12                                                                                                                                                                                         European Environment Agency
#> 13 Research Data Archive/Computational and Information Systems Laboratory/National Center for Atmospheric Research/University Corporation for Atmospheric Research; European Centre for Medium-Range Weather Forecasts
#> 14                                                                                                                  Steinig, Sebastian; Abe-Ouchi, Ayako; De Boer, Agatha M.; Chan, Wing-Le; Donnadieu, Yannick et al.
#> 15                                                                                                                                 Bossu, Remy; Landès, Matthieu; Roussel, Fréderic; Steed, Robert; Mazet-Roux, Gilles
#> 16                                                                                                                                                                    Intergovernmental Panel on Climate Change - IPCC
#> 17                                                                                                                                          Frolking, S., T. Milliman, R. Mahtta, A. Paget, D. G. Long, and K. C. Seto
#> 18                                                                                                                                                                                                     Murata, Akihiko
#> 19                                                                                                                                               Schumacher, Mia; Sommer, Stefan; Kampmeier, Mareike; Schott, Thorsten
#> 20                                                                                                                                                                                                                    
#> 21                                                                                                                                                                                                                    
#> 22                                                                                                                                                                                                                    
#> 23                                                                                                                                                                                                                    
#> 24                                                                                                                                                                                                                    
#> 25                                                                                                                                                                                                                    
#> 26                                                                                                                                                                                                                    
#> 27                                                                                                                                                                                                                    
#> 28                                                                                                                                                                                                                    
#> 29                                                                                                                                                                                                                    
#> 30                                                                                                                                                                                                                    
#> 31                                                                                                                                                                                                                    
#> 32                                                                                                                                                                                                                    
#> 33                                                                                                                                                                                                                    
#> 34                                                                                                                                                                                                                    
#> 35                                                                                                                                                                                                                    
#> 36                                                                                                                                                                                                                    
#> 37                                                                                                                                                                                                                    
#> 38                                                                                                                                                                                                                    
#> 39                                                                                                                                                                                                                    
#> 40                                                                                                                                                                                                                    
#> 41                                                                                                                                                                                                                    
#> 42                                                                                                                                                                                                                    
#> 43                                                                                                                                                                                                                    
#> 44                                                                                                                                                                                                                    
#> 45                                                                                                                                                                                                                    
#> 46                                                                                                                                                                                                                    
#> 47                                                                                                                                                                                                                    
#> 48                                                                                                                                                                                                                    
#> 49                                                                                                                                                                                                                    
#> 50                                                                                                                                                                                                                    
#> 51                                                                                                                                                                                                                    
#> 52                                                                                                                                                                                                                    
#> 53                                                                                                                                                                                                                    
#> 54                                                                                                                                                                                                                    
#> 55                                                                                                                                                                                                                    
#> 56                                                                                                                                                                                                                    
#>                                                                                                                                                                                                                                                                                                                                                                                                            keywords
#> 1  DATE/TIME; LATITUDE; LONGITUDE; Wind direction; Wind speed; Temperature, air; -; Watch; Glasses; Course; Distance; Declination; Wind scale reference; Sensor reading; Wind direction description; Wind force description; Gusts; Precipitation/Rain; Fog; Snow type; Thunder; Hail; Sea ice; Comment; Identification; Underway cruise track measurements; Cliwoc_cruise; Climatological Database for the Worlds 
#> 2  DATE/TIME; LATITUDE; LONGITUDE; Wind direction; Wind speed; Landmark; Bearing; Distance to landmark; Course; Distance; Declination; Wind direction description; Wind force description; Present weather; Precipitation description; State of the sea description; Clearness; Gusts; Precipitation/Rain; Fog; Snow type; Thunder; Hail; Sea ice; Comment; Identification; Underway cruise track measurements; Cli
#> 3   DATE/TIME; LATITUDE; LONGITUDE; Wind direction; Wind speed; Landmark; Bearing; Distance to landmark; -; Course; Distance; Declination; Wind direction description; Wind force description; Present weather; Precipitation description; State of the sea description; Clearness; Gusts; Precipitation/Rain; Fog; Snow type; Thunder; Hail; Sea ice; Comment; Identification; Underway cruise track measurements;
#> 4  DATE/TIME; LATITUDE; LONGITUDE; Wind direction; Wind speed; Pressure, atmospheric; Temperature, air; -; Watch; Glasses; Course; Distance; Declination; Wind scale reference; Sensor reading; Wind direction description; Wind force description; Gusts; Precipitation/Rain; Fog; Snow type; Thunder; Hail; Sea ice; Comment; Identification; Underway cruise track measurements; Cliwoc_cruise; Climatological D
#> 5  DATE/TIME; LATITUDE; LONGITUDE; Wind direction; Wind speed; Image number/name; Landmark; Bearing; Distance to landmark; -; Watch; Glasses; Comment; Course; Distance; Comment 2 (continued); Declination; Wind direction description; Current direction description; Current speed description; Wind force description; Present weather; Precipitation description; State of the sea description; Cloud type; Cl
#> 6                                                                                                                                                                                                                                       Identification; Station label; Variable; LATITUDE; LONGITUDE; ELEVATION; DATE/TIME; Binary Object; A Palaeoreanalysis To Understand Decadal Climate Variability (PALAEO-RA)
#> 7                                                                                                                                                                                                                                                  Climate; CDRMIP; CMIP6; CMIP6.CDRMIP.CNRM-CERFACS.CNRM-ESM2-1; CNRM-CERFACS; CNRM-ESM2-1; IPCC; IPCC-AR6; IPCC-AR6_CMIP6; IPCC-DDC; climate change; model-output
#> 8                                                                                                                                                                                                                                                            Climate; CMIP; CMIP6; CMIP6.CMIP.NASA-GISS.GISS-E2-1-G; GISS-E2-1-G; IPCC; IPCC-AR6; IPCC-AR6_CMIP6; IPCC-DDC; NASA-GISS; climate change; model-output
#> 9                                                                                                                                                                                                                                                                          Climate; C4MIP; CCCma; CMIP6; CMIP6.C4MIP.CCCma.CanESM5; CanESM5; IPCC; IPCC-AR6; IPCC-AR6_CMIP6; IPCC-DDC; climate change; model-output
#> 10                                                                                                                                                                                                                                                                    Climate; CESM2-FV2; CMIP; CMIP6; CMIP6.CMIP.NCAR.CESM2-FV2.amip; IPCC; IPCC-AR6; IPCC-AR6_CMIP6; IPCC-DDC; NCAR; climate change; model-output
#> 11                                                                                                                                                                                                                                                      Climate; CCCma; CMIP6; CMIP6.ScenarioMIP.CCCma.CanESM5.ssp119; CanESM5; IPCC; IPCC-AR6; IPCC-AR6_CMIP6; IPCC-DDC; ScenarioMIP; climate change; model-output
#> 12 Land cover; Copernicus; Imperviousness; IMCC; High Resolution Layer; Change; IDP_shortname_Imperviousness_Classified_Change_20m_2006-2009; IDP_topics_Land_use; IDP_DPSIR_StateTrend; IDP_DPSIR_State; IDP_DPSIR_Pressure; Pan-European component; EEA39; geospatial data; sealing; built environment; landscape alteration; soil surface sealing; urban area; land use; European; 2018 3.6.1; Soil; Buildings a
#> 13                                                 EARTH SCIENCE > ATMOSPHERE > CLOUDS > CLOUD MICROPHYSICS > CLOUD LIQUID WATER/ICE; EARTH SCIENCE > ATMOSPHERE > AIR QUALITY > TROPOSPHERIC OZONE; EARTH SCIENCE > ATMOSPHERE > ATMOSPHERIC WATER VAPOR > WATER VAPOR INDICATORS > HUMIDITY; EARTH SCIENCE > ATMOSPHERE > ATMOSPHERIC WINDS > UPPER LEVEL WINDS; EARTH SCIENCE > ATMOSPHERE > ATMOSPHERIC WINDS &
#> 14                                                                                                                                                                                                                                                                                                                                                               Atmospheric sciences and Earth Observation Imagery
#> 15                                                                                                                                                                                                   Citizen Science; Macroseismic observations; Rapid Disaster Response; EARTH SCIENCE SERVICES > HAZARDS MANAGEMENT > DISASTER RESPONSE; technology > information technology > multimedia technology; The Present
#> 16                                                                                                                                                                                                                                                                                     Earth and Environmental Sciences; Continent; ATMOSPHERE; EARTH SCIENCE; EMISSIONS; Climate; Global; Environment; AIR QUALITY
#> 17                                                                                                                                                                                                                               Earth and Environmental Sciences; ATMOSPHERE; Remote Sensing; ATMOSPHERIC RADIATION; Urban; Climatology/Meteorology/Atmosphere; EARTH SCIENCE; Global; REFLECTANCE; Sustainability
#> 18 DATE/TIME; LATITUDE; LONGITUDE; DEPTH, water; Salinity; Temperature, water; Temperature at equilibration; Pressure, atmospheric; Pressure at equilibration; Salinity, interpolated; Pressure, atmospheric, interpolated; Depth, bathymetric, interpolated/gridded; Distance; xCO2 (air), interpolated; xCO2 (water) at equilibrator temperature (dry air); Carbon dioxide (water), partial pressure, at equilibr
#> 19 Bathymetry; Multibeam Echosounder; Event label; Binary Object; Binary Object (Media Type); Binary Object (File Size); Kongsberg datagram raw file name; File content; Data file recording duration; Data file recording distance; Ship speed; Number of pings; Start of data file recording, date/time; Start of data file recording, latitude; Start of data file recording, longitude; Start of data file, hea
#> 20                                                                                                                                                                                                                                                                                                                                                                                 demography; population; worldpop
#> 21                                                                                                                                                                                                                                                                                                                                                                              copernicus; daily; forecast; oceans
#> 22                                                                                                                                                                                                                                                                                                                                                                      copernicus; currents; insitu; oceans; radar
#> 23                                                                                                                                                                                                                                                                                                                                                                                               copernicus; oceans
#> 24                                                                                                                                                                                                                                                                                                                                      borders; county; districts; fao; gaul; infrastructure-boundaries; table; un
#> 25                                                                                                                                                                                                                                                                                                                                     agriculture; fao; forest; global; plant-productivity; population; rural-area
#> 26                                                                                                                                                                                                                                                                                                                                                                c2; global; landsat; satellite-imagery; toa; usgs
#> 27                                                                                                                                                                                                                                                                                                                         c2; etm; global; l7; landsat; le7; nrt; radiance; rt; satellite-imagery; t1; tier1; usgs
#> 28                                                                                                                                                                                                                                                                                                                                  c2; global; l3; landsat; lm3; mss; radiance; satellite-imagery; t1; tier1; usgs
#> 29                                                                                                                                                                                                                                                                                                                                                                    global; landsat; satellite-imagery; toa; usgs
#> 30                                                                                                                                                                                                                                                                                                                        hydrography; hydrosheds; merit; river-width; surface-ground-water; upstream-drainage-area
#> 31                                                                                                                                                                                                                                                                                                                                                      built; development; impervious; population; tsinghua; urban
#> 32                                                                                                                                                                                                                                                                                                                                                             borders; countries; infrastructure-boundaries; table
#> 33                                                                                                                                                                                                                                                                                            geophysical; hydroatlas; hydrography; hydrology; hydrosheds; srtm; surface-ground-water; table; water; watershed; wwf
#> 34                                                                                                                                                                                                                                                                                                                                                        global; infrastructure-boundaries; map; population; urban
#> 35                                                                                                                                                                                                                                                                                                                              classification; ecosystems; global; landcover; surface-ground-water; water; wetland
#> 36                                                                                                                                                                                                                                                                                                                                             CMIP6; Climate Impact Lab; Rhodium Group; Precipitation; Temperature
#> 37                                                                                                                                                                                                                                                                                                                                                                                Global; Land Cover; Sentinel; ESA
#> 38                                                                                                                                                                                                                                                                                                                                vito; copernicus; esa; land cover; environment; worldcover; sentinel-2; composite
#> 39                                                                                                                                                                                                                                                                                                                                vito; copernicus; esa; land cover; environment; worldcover; sentinel-2; composite
#> 40                                                                                                                                                                                                                                                                                                                                vito; copernicus; esa; land cover; environment; worldcover; sentinel-1; composite
#> 41                                                                                                                                                                                                                                                         hyperspectral; earth observation; in-orbit demonstration; vis; nir; vito; terrascope; esa; orthoimagery; iperlite; radiometry; environment; level-2; l2a
#> 42                                                                                                                                                                                                                                                                                                                                                    seafloor; deep sea; seamounts; global; topography; bathymetry
#> 43                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 44                                                                                                                                                                                                                                                                                                                                                                                         Atmosphere; Level 1 Data
#> 45                                                                                                                                                                                                                                                                                                                                       EOC; GlobalSnowPack; MODIS; Terra; Aqua; Snow; Snow Cover Duration; Yearly
#> 46                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 47                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 48                                                                                                                                                                                                                                                                                                                                            EOC; TIMELINE; AVHRR; L3; LSTD; Timeseries for global change analysis
#> 49                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 50                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 51                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 52                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 53                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 54                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 55                                                                                                                                                                                                                                                                                                                                                                                                                 
#> 56                                                                                                                                                                                                                                                                                                                                                                                                                 
#>                                                                                          themes
#> 1                                climate and weather;oceans and coasts;snow, ice and permafrost
#> 2                                climate and weather;snow, ice and permafrost;oceans and coasts
#> 3                                climate and weather;snow, ice and permafrost;oceans and coasts
#> 4     climate and weather;atmosphere and air quality;snow, ice and permafrost;oceans and coasts
#> 5                                climate and weather;snow, ice and permafrost;oceans and coasts
#> 6                                                     terrain and elevation;climate and weather
#> 7                                                                           climate and weather
#> 8                                                                           climate and weather
#> 9                                                                           climate and weather
#> 10                                                                          climate and weather
#> 11                                                                          climate and weather
#> 12                                      land cover and land use;soil;population and settlements
#> 13                                               climate and weather;atmosphere and air quality
#> 14                                                                   atmosphere and air quality
#> 15                                                                              natural hazards
#> 16                                               climate and weather;atmosphere and air quality
#> 17                    climate and weather;atmosphere and air quality;population and settlements
#> 18     atmosphere and air quality;bathymetry and seafloor;climate and weather;oceans and coasts
#> 19 bathymetry and seafloor;terrain and elevation;transport and infrastructure;oceans and coasts
#> 20                                                                   population and settlements
#> 21                                                                            oceans and coasts
#> 22                                                                            oceans and coasts
#> 23                                                                            oceans and coasts
#> 24                                           boundaries and places;transport and infrastructure
#> 25                                                           vegetation and forests;agriculture
#> 26                                             terrain and elevation;atmosphere and air quality
#> 27                                                                        terrain and elevation
#> 28                                                                        terrain and elevation
#> 29                                                                   atmosphere and air quality
#> 30                                                                          water and hydrology
#> 31                                           land cover and land use;population and settlements
#> 32                                           boundaries and places;transport and infrastructure
#> 33                             geology and geophysics;terrain and elevation;water and hydrology
#> 34                population and settlements;boundaries and places;transport and infrastructure
#> 35                                                  land cover and land use;water and hydrology
#> 36                                                                          climate and weather
#> 37                                                                      land cover and land use
#> 38                                                                      land cover and land use
#> 39                                                                      land cover and land use
#> 40                                                                      land cover and land use
#> 41                                                 vegetation and forests;imagery and base maps
#> 42                                                terrain and elevation;bathymetry and seafloor
#> 43                                                                   population and settlements
#> 44                                                                   atmosphere and air quality
#> 45                                                                     snow, ice and permafrost
#> 46                                                                          climate and weather
#> 47                                                                          climate and weather
#> 48                                                                          climate and weather
#> 49                                                                          climate and weather
#> 50                                                                          climate and weather
#> 51                                                                          climate and weather
#> 52                                                           vegetation and forests;agriculture
#> 53                                                                       vegetation and forests
#> 54   bathymetry and seafloor;atmosphere and air quality;oceans and coasts;imagery and base maps
#> 55                                                                        terrain and elevation
#> 56                                                                        imagery and base maps
#>          theme_basis                                           data_types
#> 1  title or keywords                                                     
#> 2  title or keywords                                                     
#> 3  title or keywords                                                     
#> 4  title or keywords                                                     
#> 5  title or keywords                                                     
#> 6  title or keywords                       station or observation network
#> 7  title or keywords                            gridded data;model output
#> 8  title or keywords                            gridded data;model output
#> 9  title or keywords                            gridded data;model output
#> 10 title or keywords                            gridded data;model output
#> 11 title or keywords                            gridded data;model output
#> 12 title or keywords                       gridded data;satellite product
#> 13 title or keywords                                         gridded data
#> 14 title or keywords                                    satellite product
#> 15 title or keywords                                                     
#> 16 title or keywords                                                     
#> 17 title or keywords                                    satellite product
#> 18 title or keywords                        gridded data;map;model output
#> 19 title or keywords                                                  map
#> 20 title or keywords                                         gridded data
#> 21 title or keywords                       gridded data;satellite product
#> 22 title or keywords                       gridded data;satellite product
#> 23 title or keywords                       gridded data;satellite product
#> 24 title or keywords                                         vector layer
#> 25 title or keywords                                         gridded data
#> 26       description                       gridded data;satellite product
#> 27       description                       gridded data;satellite product
#> 28       description                       gridded data;satellite product
#> 29       description                       gridded data;satellite product
#> 30 title or keywords                                         gridded data
#> 31 title or keywords                                         gridded data
#> 32 title or keywords                                         vector layer
#> 33 title or keywords                       satellite product;vector layer
#> 34 title or keywords                                     gridded data;map
#> 35 title or keywords                                         gridded data
#> 36 title or keywords                            gridded data;model output
#> 37 title or keywords                       gridded data;satellite product
#> 38 title or keywords                       gridded data;satellite product
#> 39 title or keywords                       gridded data;satellite product
#> 40 title or keywords                       gridded data;satellite product
#> 41 title or keywords aerial or UAV imagery;gridded data;satellite product
#> 42 title or keywords                                         gridded data
#> 43 title or keywords                                         gridded data
#> 44 title or keywords                       gridded data;satellite product
#> 45 title or keywords                       gridded data;satellite product
#> 46 title or keywords                       gridded data;satellite product
#> 47 title or keywords                       gridded data;satellite product
#> 48       description                       gridded data;satellite product
#> 49 title or keywords                                         gridded data
#> 50 title or keywords                                         gridded data
#> 51 title or keywords                            gridded data;model output
#> 52 title or keywords                                         gridded data
#> 53 title or keywords                                         gridded data
#> 54       description                       gridded data;satellite product
#> 55 title or keywords                       gridded data;satellite product
#> 56       description                       gridded data;satellite product
#>                data_kind             platforms resolution_m resolution_class
#> 1  site or campaign data                                 NA       not stated
#> 2  site or campaign data                                 NA       not stated
#> 3  site or campaign data                                 NA       not stated
#> 4  site or campaign data                                 NA       not stated
#> 5  site or campaign data                                 NA       not stated
#> 6    observation network                                 NA       not stated
#> 7       layer or product                                 NA       not stated
#> 8       layer or product                                 NA       not stated
#> 9       layer or product                                 NA       not stated
#> 10      layer or product                                 NA       not stated
#> 11      layer or product                                 NA       not stated
#> 12      layer or product                               20.0         10-100 m
#> 13      layer or product                                 NA       not stated
#> 14      layer or product                                 NA       not stated
#> 15 site or campaign data                                 NA       not stated
#> 16 site or campaign data                                 NA       not stated
#> 17      layer or product                             5566.0          1-10 km
#> 18      layer or product                                 NA       not stated
#> 19 site or campaign data  ship-borne multibeam       1100.0          1-10 km
#> 20      layer or product                                 NA       not stated
#> 21      layer or product                           445280.0           >10 km
#> 22      layer or product                                 NA       not stated
#> 23      layer or product                 MODIS       4000.0          1-10 km
#> 24      layer or product                              500.0       100 m-1 km
#> 25      layer or product                              100.0       100 m-1 km
#> 26      layer or product               Landsat           NA       not stated
#> 27      layer or product               Landsat           NA       not stated
#> 28      layer or product               Landsat           NA       not stated
#> 29      layer or product               Landsat           NA       not stated
#> 30      layer or product                                 NA       not stated
#> 31      layer or product                               30.0         10-100 m
#> 32      layer or product                                 NA       not stated
#> 33      layer or product                  SRTM           NA       not stated
#> 34      layer or product                                 NA       not stated
#> 35      layer or product                               10.0         10-100 m
#> 36      layer or product                                 NA       not stated
#> 37      layer or product Sentinel-1;Sentinel-2         10.0         10-100 m
#> 38      layer or product            Sentinel-2         20.0         10-100 m
#> 39      layer or product            Sentinel-2         10.0         10-100 m
#> 40      layer or product            Sentinel-1         10.0         10-100 m
#> 41      layer or product                                 NA       not stated
#> 42      layer or product                                 NA       not stated
#> 43      layer or product                              926.1       100 m-1 km
#> 44      layer or product                                 NA       not stated
#> 45      layer or product                 MODIS           NA       not stated
#> 46      layer or product                 MODIS       1000.0          1-10 km
#> 47      layer or product           GPM or TRMM       1000.0          1-10 km
#> 48      layer or product                 AVHRR           NA       not stated
#> 49      layer or product                                 NA       not stated
#> 50      layer or product                             1000.0          1-10 km
#> 51      layer or product                                 NA       not stated
#> 52      layer or product                             1000.0          1-10 km
#> 53      layer or product                             1000.0          1-10 km
#> 54      layer or product    Landsat;Sentinel-2           NA       not stated
#> 55      layer or product                  SRTM           NA       not stated
#> 56      layer or product            Sentinel-2           NA       not stated
#>    period_start period_end          extent
#> 1          1849       1849 multi-continent
#> 2            NA         NA multi-continent
#> 3          1808       1808 multi-continent
#> 4          1852       1852 multi-continent
#> 5            NA         NA multi-continent
#> 6          2021       2021          global
#> 7            NA         NA          global
#> 8            NA         NA          global
#> 9            NA         NA          global
#> 10           NA         NA          global
#> 11           NA         NA          global
#> 12         2006       2009 multi-continent
#> 13           NA         NA          global
#> 14           NA         NA          global
#> 15         2014       2021          global
#> 16         1990       1990          global
#> 17         1993       2020          global
#> 18           NA         NA multi-continent
#> 19         2006       2026 multi-continent
#> 20         2015       2031          global
#> 21         2022       2025          global
#> 22         2025       2025          global
#> 23         2025       2026          global
#> 24         2025       2025          global
#> 25         2019       2019          global
#> 26         2021       2026          global
#> 27         1999       2024          global
#> 28         1978       1983          global
#> 29         1984       2011          global
#> 30         1987       2017          global
#> 31         1985       2018          global
#> 32         2023       2023          global
#> 33         2000       2000          global
#> 34         2023       2023          global
#> 35         2017       2026          global
#> 36         1950       1950          global
#> 37         2020       2021          global
#> 38         2021       2021          global
#> 39         2021       2021          global
#> 40         2021       2021          global
#> 41         2026       2026          global
#> 42         1970       1970          global
#> 43         2000       2020          global
#> 44         2008       2008          global
#> 45         2000       2025          global
#> 46         2000       2018          global
#> 47         2007       2019          global
#> 48         1981       2022 multi-continent
#> 49         1960       1991          global
#> 50         2026       2026        regional
#> 51         1981       1981          global
#> 52         2005       2005          global
#> 53         2001       2019          global
#> 54         1984       2022          global
#> 55         2000       2000          global
#> 56         2024       2024          global
#>                                                                     regions
#> 1                                          Africa;Asia;Europe;South America
#> 2                                  Africa;Asia;Europe;Oceania;South America
#> 3                                               Africa;Europe;South America
#> 4                                          Africa;Asia;Europe;South America
#> 5                                                        Africa;Asia;Europe
#> 6         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 7         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 8         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 9         Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 10        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 11        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 12                                                       Africa;Asia;Europe
#> 13        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 14        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 15        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 16        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 17        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 18 Africa;Antarctica;Asia;Europe;North America;Oceania;South America;oceans
#> 19                    Africa;Asia;Europe;North America;South America;oceans
#> 20        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 21        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 22        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 23        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 24        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 25        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 26        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 27        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 28        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 29        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 30        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 31        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 32        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 33        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 34        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 35        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 36        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 37        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 38        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 39        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 40        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 41        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 42        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 43        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 44        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 45        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 46        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 47        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 48                                         Africa;Asia;Europe;North America
#> 49        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 50                                                                   Europe
#> 51        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 52        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 53        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 54        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 55        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#> 56        Africa;Antarctica;Asia;Europe;North America;Oceania;South America
#>    region_basis      west    south     east   north        licence_class
#> 1   coordinates  -36.4700 -40.5200 106.8600 50.1800          CC BY (any)
#> 2   coordinates  -39.5800 -36.6300 116.2200 51.3800          CC BY (any)
#> 3   coordinates  -38.4300 -32.7000  15.6700 50.7700          CC BY (any)
#> 4   coordinates  -42.1700 -35.7200 105.3000 51.4700          CC BY (any)
#> 5   coordinates  -27.1300 -38.1000  76.5200 49.3300          CC BY (any)
#> 6   coordinates -176.6000 -54.8000 178.9000 72.7800          CC BY (any)
#> 7   coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 8   coordinates -180.0000 -90.0000 180.0000 90.0000 CC0 or public domain
#> 9   coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 10  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 11  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 12  coordinates  -31.2684  27.6375  44.8212 71.1855   other open licence
#> 13  coordinates -180.0000 -88.9280 180.0000 88.9280          CC BY (any)
#> 14  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 15  coordinates -168.8680 -53.1368 178.4230 67.9423          CC BY (any)
#> 16  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 17  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 18  coordinates -169.4750 -68.0610 179.1385 76.5808          CC BY (any)
#> 19  coordinates  -81.7375 -37.7734  73.5506 67.7484          CC BY (any)
#> 20  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 21  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 22  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 23  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 24  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 25  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 26  coordinates -180.0000 -90.0000 180.0000 90.0000 CC0 or public domain
#> 27  coordinates -180.0000 -90.0000 180.0000 90.0000 CC0 or public domain
#> 28  coordinates -180.0000 -90.0000 180.0000 90.0000 CC0 or public domain
#> 29  coordinates -180.0000 -90.0000 180.0000 90.0000 CC0 or public domain
#> 30  coordinates -180.0000 -90.0000 180.0000 90.0000   other open licence
#> 31  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 32  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 33  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 34  coordinates -180.0000 -90.0000 180.0000 90.0000   other open licence
#> 35  coordinates -180.0000 -57.0000 180.0000 84.0000          CC BY (any)
#> 36  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 37  coordinates -180.0000 -60.0000 180.0000 82.7500          CC BY (any)
#> 38  coordinates -180.0000 -60.0000 180.0000 83.0000          CC BY (any)
#> 39  coordinates -180.0000 -60.0000 180.0000 83.0000          CC BY (any)
#> 40  coordinates -180.0000 -60.0000 180.0000 83.0000          CC BY (any)
#> 41  coordinates -180.0000 -56.0000 180.0000 75.0000          CC BY (any)
#> 42  coordinates -180.0000 -74.0000 180.0000 79.9000          CC BY (any)
#> 43  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 44  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 45  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 46  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 47  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 48  coordinates  -56.5200  24.2900  72.9000 58.9600          CC BY (any)
#> 49  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 50  coordinates   -0.8200  42.0300  17.7100 50.5000          CC BY (any)
#> 51  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 52  coordinates -180.0000 -60.0000 180.0000 90.0000          CC BY (any)
#> 53  coordinates -180.0000 -60.0000 180.0000 90.0000          CC BY (any)
#> 54  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#> 55  coordinates -180.0000 -56.0001 180.0000 60.0001   other open licence
#> 56  coordinates -180.0000 -90.0000 180.0000 90.0000          CC BY (any)
#>      access_route
#> 1   open download
#> 2   open download
#> 3   open download
#> 4   open download
#> 5   open download
#> 6   open download
#> 7   open download
#> 8   open download
#> 9   open download
#> 10  open download
#> 11  open download
#> 12  open download
#> 13  open download
#> 14  open download
#> 15  open download
#> 16  open download
#> 17  open download
#> 18  open download
#> 19  open download
#> 20 cloud platform
#> 21 cloud platform
#> 22 cloud platform
#> 23 cloud platform
#> 24 cloud platform
#> 25 cloud platform
#> 26 cloud platform
#> 27 cloud platform
#> 28 cloud platform
#> 29 cloud platform
#> 30 cloud platform
#> 31 cloud platform
#> 32 cloud platform
#> 33 cloud platform
#> 34 cloud platform
#> 35 cloud platform
#> 36 cloud platform
#> 37 cloud platform
#> 38       see link
#> 39       see link
#> 40       see link
#> 41       see link
#> 42       see link
#> 43       see link
#> 44       see link
#> 45       see link
#> 46       see link
#> 47       see link
#> 48       see link
#> 49       see link
#> 50       see link
#> 51       see link
#> 52       see link
#> 53       see link
#> 54       see link
#> 55       see link
#> 56       see link
#>                                                                                related_paper_dois
#> 1                                                                                                
#> 2                                                                                                
#> 3                                                                                                
#> 4                                                                                                
#> 5                                                                                                
#> 6                                                                                                
#> 7                                                                                                
#> 8  10.1088/1748-9326/ac80ce;10.5194/acp-2020-732;10.5194/acp-21-4231-2021;10.5194/tc-14-3155-2020
#> 9             10.1016/j.enbuild.2022.112198;10.1038/s41561-021-00859-1;10.3390/geographies2010003
#> 10                             10.1029/2021gl096628;10.1029/2021jd036085;10.1175/jcli-d-20-0970.1
#> 11                                                                        10.1126/science.aaz3658
#> 12                                                                                               
#> 13                                                                                               
#> 14                                                                                               
#> 15                                                                                               
#> 16                                                                                               
#> 17                                                                                               
#> 18                                                                                               
#> 19                                                                                               
#> 20                                                                                               
#> 21                                                                                               
#> 22                                                                                               
#> 23                                                                                               
#> 24                                                                                               
#> 25                                                                   10.1016/j.oneear.2020.08.016
#> 26                                                                                               
#> 27                                                                                               
#> 28                                                                                               
#> 29                                                                                               
#> 30                                                                                               
#> 31                                                                                               
#> 32                                                                                               
#> 33                                                                                               
#> 34                                                                                               
#> 35                                                                                               
#> 36                                                                    10.5194/egusphere-2022-1513
#> 37                                                                                               
#> 38                                                                                               
#> 39                                                                                               
#> 40                                                                                               
#> 41                                                                                               
#> 42                                                                                               
#> 43                                                                                               
#> 44                                                                                               
#> 45                                                                                               
#> 46                                                                                               
#> 47                                                                                               
#> 48                                                                                               
#> 49                                                                                               
#> 50                                                                                               
#> 51                                                                                               
#> 52                                                                                               
#> 53                                                                                               
#> 54                                                                                               
#> 55                                                                                               
#> 56                                                                                               
#>    citations views downloads
#> 1         NA    NA        NA
#> 2         NA    NA        NA
#> 3         NA    NA        NA
#> 4         NA    NA        NA
#> 5         NA    NA        NA
#> 6         NA    NA        NA
#> 7         NA    NA        NA
#> 8          1    NA        NA
#> 9         NA    NA        NA
#> 10         4    NA        NA
#> 11        14    NA        NA
#> 12        NA    NA        NA
#> 13        NA    NA        NA
#> 14         4    NA        NA
#> 15         1    NA        NA
#> 16        NA    10        NA
#> 17        NA    43        NA
#> 18        NA    NA        NA
#> 19        24     1        NA
#> 20        NA    NA        NA
#> 21        NA    NA        NA
#> 22        NA    NA        NA
#> 23        NA    NA        NA
#> 24        NA    NA        NA
#> 25        NA    NA        NA
#> 26        NA    NA        NA
#> 27        NA    NA        NA
#> 28        NA    NA        NA
#> 29        NA    NA        NA
#> 30        NA    NA        NA
#> 31        NA    NA        NA
#> 32        NA    NA        NA
#> 33        NA    NA        NA
#> 34        NA    NA        NA
#> 35        NA    NA        NA
#> 36        NA    NA        NA
#> 37        NA    NA        NA
#> 38        NA    NA        NA
#> 39        NA    NA        NA
#> 40        NA    NA        NA
#> 41        NA    NA        NA
#> 42        NA    NA        NA
#> 43        NA    NA        NA
#> 44        NA    NA        NA
#> 45        NA    NA        NA
#> 46        NA    NA        NA
#> 47        NA    NA        NA
#> 48        NA    NA        NA
#> 49        NA    NA        NA
#> 50        NA    NA        NA
#> 51        NA    NA        NA
#> 52        NA    NA        NA
#> 53        NA    NA        NA
#> 54        NA    NA        NA
#> 55        NA    NA        NA
#> 56        NA    NA        NA
#>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   description
#> 1                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
#> 2                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
#> 3                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
#> 4                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
#> 5                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
#> 6                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
#> 7     Project: Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets - These data have been generated as part of the internationally-coordinated Coupled Model Intercomparison Project Phase 6 (CMIP6; see also GMD Special Issue: http://www.geosci-model-dev.net/special_issue590.html). The simulation data provides a basis for climate research designed to answer fundamental science questions and serves as resource for authors of the Sixth Assessment Report of the Intergovernmental Panel on Climate Change (IPCC-AR6). CMIP6 is a project coordinated by the Working Group on Coupled Modelling (WGCM)
#> 8     Project: Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets - These data have been generated as part of the internationally-coordinated Coupled Model Intercomparison Project Phase 6 (CMIP6; see also GMD Special Issue: http://www.geosci-model-dev.net/special_issue590.html). The simulation data provides a basis for climate research designed to answer fundamental science questions and serves as resource for authors of the Sixth Assessment Report of the Intergovernmental Panel on Climate Change (IPCC-AR6). CMIP6 is a project coordinated by the Working Group on Coupled Modelling (WGCM)
#> 9     Project: Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets - These data have been generated as part of the internationally-coordinated Coupled Model Intercomparison Project Phase 6 (CMIP6; see also GMD Special Issue: http://www.geosci-model-dev.net/special_issue590.html). The simulation data provides a basis for climate research designed to answer fundamental science questions and serves as resource for authors of the Sixth Assessment Report of the Intergovernmental Panel on Climate Change (IPCC-AR6). CMIP6 is a project coordinated by the Working Group on Coupled Modelling (WGCM)
#> 10    Project: Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets - These data have been generated as part of the internationally-coordinated Coupled Model Intercomparison Project Phase 6 (CMIP6; see also GMD Special Issue: http://www.geosci-model-dev.net/special_issue590.html). The simulation data provides a basis for climate research designed to answer fundamental science questions and serves as resource for authors of the Sixth Assessment Report of the Intergovernmental Panel on Climate Change (IPCC-AR6). CMIP6 is a project coordinated by the Working Group on Coupled Modelling (WGCM)
#> 11    Project: Coupled Model Intercomparison Project Phase 6 (CMIP6) datasets - These data have been generated as part of the internationally-coordinated Coupled Model Intercomparison Project Phase 6 (CMIP6; see also GMD Special Issue: http://www.geosci-model-dev.net/special_issue590.html). The simulation data provides a basis for climate research designed to answer fundamental science questions and serves as resource for authors of the Sixth Assessment Report of the Intergovernmental Panel on Climate Change (IPCC-AR6). CMIP6 is a project coordinated by the Working Group on Coupled Modelling (WGCM)
#> 12   The high resolution imperviousness products capture the percentage and change of soil sealing. Built-up areas are characterized by the substitution of the original (semi-) natural land cover or water surface with an artificial, often impervious cover. These artificial surfaces are usually maintained over long periods of time. A series of high resolution imperviousness datasets (for the 2006, 2009, 2012 and 2015 reference years) with all artificially sealed areas was produced using automatic derivation based on calibrated Normalized Difference Vegetation Index (NDVI). This series of imperviousn
#> 13   DS126.2 represents a dataset implemented and computed by NCAR's Data Support Section, and forms an essential part of efforts undertaken in late 2004, early 2005, to produce an archive of selected segments of ERA-40 on a standard transformation grid. In this case, ERA-40 monthly mean upper air variables on 60 model levels were transformed from either spherical harmonics (surface geopotential, temperature, vertical pressure velocity, vorticity, logarithm of surface pressure, divergence), or a reduced N80 Gaussian grid (specific humidity, ozone mass mixing ratio, cloud liquid water content, cloud
#> 14   This dataset contains output from 35 climate model simulations of the warm early Eocene Climatic Optimum (EECO; ∼ 50 million years ago) and corresponding preindustrial reference experiments. The dataset combines global model output from nine coupled climate models (CESM1.2-CAM5, COSMOS-landveg-r2413, GFDL-CM2.1, HadCM3B-M2.1aN, HadCM3BL-M2.1aN, INM-CM4-8, IPSLCM5A2, MIROC4m and NorESM1-F) that have carried out coordinated simulations as part of the Deep-Time Model Intercomparison Project (DeepMIP). Climatological means and time series data of the respective last 100 model years for a total of 
#> 15   The European-Mediterranean Seismological Centre (EMSC) is a non-profit scientific organization aiming at establishing and operating a rapid earthquake detection system globally and in particular in the European and Mediterranean regions as well as facilitating exchange between seismological institutes. The EMSC has been a pioneer in citizen seismology by collecting in-situ information on the earthquake impact directly from the witnesses. The EMSC has been collecting citizen intensity felt reports at a global scale for many years via two channels: its websites and its “LastQuake” smartphone app
#> 16   The Intergovernmental Panel on Climate Change (IPCC) Special Report on Emissions Scenarios (SRES) Emissions Scenarios Dataset Version 1.1 consists of 40 global and regional greenhouse gases (GHGs) and sulfur emissions scenarios projected every 10 years beginning in 1990 through 2100. The scenarios are based on extensive assessment of driving forces and emissions in the scenario literature, alternative modeling approaches, and an open process that solicited wide participation and feedback. The scenarios provide the basis for future assessments of climate change and possible response strategies.
#> 17   The Global Monthly and Seasonal Urban and Land Backscatter Time Series, 1993-2020, is a multi-sensor, multi-decadal, data set of global microwave backscatter, for 1993 to 2020. It assembles data from C-band sensors onboard the European Remote Sensing Satellites (ERS-1 and ERS-2) covering 1993-2000, Advanced Scatterometer (ASCAT) onboard EUMETSAT satellites for 2007-2020, and the Ku-band sensor onboard the QuikSCAT satellite for 1999-2009, onto a common spatial grid (0.05 degree latitude /longitude resolution) and time step (both monthly and seasonal). Data are provided for all land (except hig
#> 18                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   Cruise QC flag: A (see further details). The Fair Data Use Statement for SOCAT can be found at hdl:10013/epic.48576.d001
#> 19    Raw multibeam bathymetry data were collected aboard RV METEOR during cruise M215 using a Kongsberg EM 710 multibeam echosounder. The expedition took place during 2025-12-17 – 2026-01-10 from Heraklion (Greece) to Limassol (Cyprus) in the Mediterranean. The overall scientific aim of the studies on the Santorini-Kolumbo System is to reconstruct geological processes that determine tsunamigenic volcanic extreme events and to improve short-term probability estimates for extreme events through new monitoring approaches. Data were recorded in the Greek EEZ. Sound velocity profiles (SVP) were applied
#> 20   The WorldPop project aims to provide detailed and open-access population distribution datasets, built using transparent and peer-reviewed approaches, to facilitate the accurate measurement of the impacts of population growth, for monitoring changes, and for planning interventions. Full details on the methods and datasets used in constructing the data, along with open access publications, are provided on the [WorldPop website](https://www.worldpop.org/). In brief, recent census-based population counts matched to their associated administrative units are disaggregated to ~100x100m grid cells thr
#> 21   The Operational Mercator Ocean biogeochemical global ocean analysis and forecast system at 1/4 degree is providing 10 days of 3D global ocean forecasts updated weekly. The time series is aggregated in time, in order to reach a two full year's time series sliding window. This product includes daily and monthly mean files of biogeochemical parameters (chlorophyll, nitrate, phosphate, silicate, dissolved oxygen, dissolved iron, primary production, phytoplankton, zooplankton, PH, and surface partial pressure of carbon dioxide) over the global ocean. The global ocean output files are displayed with
#> 22   The In Situ TAC is a distributed centre organized around 7 oceanographic regions: the global ocean and the 6 EUROGOOS regional alliances. It involves 14 partners from 11 countries in Europe. It doesn't deploy any observing system and relies on data, exclusively funded by other sources than Copernicus Marine Service. This dataset contains sea surface current observations from High-Frequency (HF) radars. Sea surface currents measured by HF radar are an average over the top 0.3-2.5 m of the water column, depending on the operating central frequency. This dataset provides total velocity components
#> 23   The Global Ocean Colour (Copernicus-GlobColour) dataset is a Bio-Geo-Chemical (BGC) product developed by ACRI-ST. Derived from multiple satellite sources like SeaWiFS, MODIS, and OLCI. It provides a comprehensive range of oceanographic variables, including: Chlorophyll (CHL), Phytoplankton Functional types and sizes (PFT), Primary Production (PP), Suspended Matter (SPM), Secchi Transparency Depth (ZSD), Diffuse Attenuation (KD490), Particulate Backscattering (BBP), Absorption Coefficient (CDM), Reflectance (RRS) and more. This dataset is a global product from the Copernicus Marine Service that
#> 24   This version of the GAUL dataset is simplified at 500m. The administrative boundaries dataset at level 2 (sub-national level) is part of the Global Administrative Unit Layers (GAUL 2025) dataset series which includes information on administrative units for all countries in the world, providing a contribution to the standardization of the spatial dataset representing administrative units. The administrative boundaries at the level 2 dataset distinguishes Districts, Counties, Municipalities and equivalents. The GAUL maintains global layers with a unified coding system at country, first (e.g. dep
#> 25                                                               The ""Tree Proximate People"" (TPP) is one of the datasets contributing to the development of indicator #13, number of forest-dependent people in extreme poverty, of the Collaborative Partnership on Forests (CPF) Global Core Set of forest-related indicators (GCS). The TPP dataset provides 4 different estimates of tree proximate people (trees outside forests), all of them for the year 2019 with a pixel size of 100 meters at a global level. [Find out more about the dataset.]( https://data.apps.fao.org/catalog/dcat/tree-proximate-people)
#> 26   Landsat 8 Collection 2 Tier 2 calibrated top-of-atmosphere (TOA) reflectance. Calibration coefficients are extracted from the image metadata. See [Chander et al. (2009)](https://www.sciencedirect.com/science/article/pii/S0034425709000169) for details on the TOA computation. Scenes not meeting Tier 1 criteria during processing are assigned to Tier 2. This includes Systematic terrain (L1GT) and Systematic (L1GS) processed scenes, as well as any L1TP scenes that do not meet the Tier 1 specifications due to significant cloud cover, insufficient ground control, and other factors. Users interested i
#> 27   Landsat 7 Collection 2 Tier 1 and Real-Time data DN values, representing scaled, calibrated at-sensor radiance. Landsat scenes with the highest available data quality are placed into Tier 1 and are considered suitable for time-series processing analysis. Tier 1 includes Level-1 Precision Terrain (L1TP) processed data that have well-characterized radiometry and are inter-calibrated across the different Landsat sensors. The georegistration of Tier 1 scenes will be consistent and within prescribed tolerances [<=12 m root mean square error (RMSE)]. All Tier 1 Landsat data can be considered consist
#> 28   Landsat 3 MSS Collection 2 Tier 1 DN values, representing scaled, calibrated at-sensor radiance. Landsat scenes with the highest available data quality are placed into Tier 1 and are considered suitable for time-series processing analysis. Tier 1 includes Level-1 Precision Terrain (L1TP) processed data that have well-characterized radiometry and are inter-calibrated across the different Landsat sensors. The georegistration of Tier 1 scenes will be consistent and within prescribed tolerances [<=12 m root mean square error (RMSE)]. All Tier 1 Landsat data can be considered consistent and inter-c
#> 29                                                                                                                                                                                                                                                                                                                                      Landsat 5 TM Collection 2 Tier 1 calibrated top-of-atmosphere (TOA) reflectance. Calibration coefficients are extracted from the image metadata. See [Chander et al. (2009)](https://www.sciencedirect.com/science/article/pii/S0034425709000169) for details on the TOA computation.
#> 30                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   Supplementary visualization layers for [MERIT Hydro](MERIT_Hydro_v1_0_1)
#> 31   This dataset contains annual change information of global impervious surface area from 1985 to 2018 at a 30m resolution. Change from pervious to impervious was determined using a combined approach of supervised classification and temporal consistency checking. Impervious pixels are defined as above 50% impervious. The year of the transition (from pervious to impervious) can be identified from the pixel value, ranging from 34 (year: 1985) to 1 (year: 2018). For example, the impervious surface in 1990 can be revealed as the pixel value greater than 29 (see the lookup table). This dataset is temp
#> 32   The geoBoundaries Global Database of Political Administrative Boundaries Database is an online, open license resource of boundaries (i.e., state, county) for every country in the world. Currently 199 total entities are tracked, including all 195 UN member states, Greenland, Taiwan, Niue, and Kosovo. Comprehensive Global Administrative Zones (CGAZ) is a set of global composites for administrative boundaries. Disputed areas are removed and replaced with polygons following US Department of State definitions. It has three boundary levels ADM0, ADM1, and ADM2, clipped to international boundaries (U
#> 33   BasinATLAS is a component of the [HydroATLAS database](https://www.hydrosheds.org/page/hydroatlas), which is a component of [HydroSHEDS](https://www.hydrosheds.org). BasinATLAS provides a standardized compendium of hydro-environmental attribute information for all watersheds of the world at high spatial resolution. This dataset includes data for 56 variables, partitioned into 281 attributes and organized in six categories: hydrology; physiography; climate; land cover & use; soils & geology; and anthropogenic influences (see Table 1 in the HydroATLAS documentation linked below). Watersheds rang
#> 34   The Overture Maps Places theme contains more than 64 million point representations of real-world entities: businesses, schools, hospitals, religious organizations, landmarks, mountain peaks, and much more. Each place record includes location coordinates, names, categories, contact information (websites, social media, emails, phones), brand information, addresses, and operating status. A confidence score indicates the certainty of each place's existence. This dataset is part of the Overture Maps Foundation's collaborative effort to develop interoperable open map data. The data is released month
#> 35   The multiannual wetland typology aggregates the annual wetland typology (`projects/global-wetland-watch/assets/results/annual/v1`) over 3-year and 5-year windows between 2017 and 2025 at 10 m resolution. It represents the maximum wetland extent and the dominant wetland type in each window: a pixel is included if it was mapped as wetland in at least one year, and its class is the most frequent wetland class over those years. In addition to the typology (`mode_class`), further bands describe model confidence and how persistently each pixel was mapped as wetland over the window. Each image covers
#> 36   The World Climate Research Programme's [6th Coupled Model Intercomparison Project (CMIP6)](https://www.wcrp-climate.org/wgcm-cmip/wgcm-cmip6) represents an enormous advance in the quality, detail, and scope of climate modeling. The [Global Downscaled Projections for Climate Impacts Research](https://github.com/ClimateImpactLab/downscaleCMIP6) dataset makes this modeling more applicable to understanding the impacts of changes in the climate on humans and society with two key developments: trend-preserving bias correction and downscaling. In this dataset, the [Climate Impact Lab](https://impactl
#> 37   The European Space Agency (ESA) [WorldCover](https://esa-worldcover.org/en) product provides global land cover maps for the years 2020 and 2021 at 10 meter resolution based on the combination of [Sentinel-1](https://sentinel.esa.int/web/sentinel/missions/sentinel-1) radar data and [Sentinel-2](https://sentinel.esa.int/web/sentinel/missions/sentinel-2) imagery. The discrete classification maps provide 11 classes defined using the Land Cover Classification System (LCCS) developed by the United Nations (UN) Food and Agriculture Organization (FAO). The map images are stored in [cloud-optimized Geo
#> 38                                                                                                                                                                                                                                                                                                                                                                          The ESA WorldCover Sentinel-2 yearly SWIR median composite is released per 1 x 1 degree tile. They are composed of a yearly median of the B11 and B12 20m SWIR bands. This offers additional information for the mapping of water and vegetation.
#> 39                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   The ESA WorldCover Sentinel-2 RGBNIR median composite is released per 1 x 1 degree tile.
#> 40                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  3 bands, VV median, VH median, VH/VV median, Radiometric Terrain Corrected SAR Backscatter, power scaled.
#> 41   IPERLITE Level-2A products are top of canopy (TOC) reflectance hyperspectral products from the IPERLITE in‑orbit demonstration mission, intended to support downstream processing and experimentation (e.g., STAC/openEO integration). Data are collected by the CSIMBA instrument and provide hyperspectral observations at 20 m ground sampling distance with 133 bands spanning 450–900 nm. **Disclaimer – Data quality (Version 1)** *IPERLITE is an in-orbit demonstration (IOD) mission, and the Level-2A V1 products are released with known radiometric limitations, particularly in the less sensitive 650–900 
#> 42                                          Seamounts are isolated elevations in the seafloor with circular or elliptical plans, comparatively steep slopes, and relatively small summit area (Menard, 1964). The vertical gravity gradient (VGG), which is the curvature of the ocean surface topography derived from satellite altimeter measurements, has been used to map the global distribution of seamounts (Kim & Wessel, 2011). We used the latest grid of VGG to update and refine the global seamount catalog; we identified 19325 new seamounts, expanding a previously published catalog having 24643 seamounts.
#> 43   This dataset represents the Census data source used to produce the GPW v4.11 populations estimates. Pixels that have the same value reflect the same data source, most often a country or territory. [General Documentation](https://sedac.ciesin.columbia.edu/data/set/gpw-v4-national-identifier-grid-rev11/docs) The Gridded Population of World Version 4 (GPWv4), Revision 11 models the distribution of global human population for the years 2000, 2005, 2010, 2015, and 2020 on 30 arc-second (approximately 1 km) grid cells. Population is distributed to cells using proportional allocation of population fr
#> 44                                                                                                                          The Advanced Microwave Sounding Unit-A (AMSU-A) is a 15-channel microwave radiometer that is used for measuring global atmospheric temperature profiles and will provide information on atmospheric water in all of its phases (with the exception of small ice particles, which are transparent at microwave frequencies). AMSU-A will provide information even in cloudy conditions. AMSU-A measures Earth radiance at frequencies (in GHz) as listed under the instrument channel information.
#> 45                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            The snow cover duration for the entire hydrological year (SCD).
#> 46   Long-term MODIS LST day-time and night-time differences at 1 km based on the 2000-2017 time series Derived using the [data.table package and quantile function in R](https://gitlab.com/openlandmap/global-layers/tree/master/input_layers/MOD11A2). For more info about the MODIS LST product see [this page](https://lpdaac.usgs.gov/products/mod11a2v006/). Antarctica is not included. To access and visualize maps outside of Earth Engine, use [this page](https://opengeohub.org/about-openlandmap). If you discover a bug, artifact or inconsistency in the LandGIS maps or if you have a question please use th
#> 47 Monthly precipitation in mm at 1 km resolution based on [SM2RAIN-ASCAT 2007-2018](https://doi.org/10.5281/zenodo.2615278), IMERG, CHELSA Climate, and WorldClim. [Downscaled to 1 km resolution using gdalwarp](https://gitlab.com/openlandmap/global-layers/tree/master/input_layers/clim1km) (cubic splines) and an average between [WorldClim](https://www.worldclim.org/data/worldclim21.html), [CHELSA Climate](https://chelsa-climate.org/), and [IMERG monthly product](https://gpm.nasa.gov/data/imerg) (see, e.g, ""3B-MO-L.GIS.IMERG.20180601.V05B.tif""). 3x higher weight is given to the SM2RAIN-ASCAT data s
#> 48                                                                                                                                                                                                                         Monthly maximum Land Surface Temperature data over Europe at 1-km resolution, derived from 40+ years of AVHRR satellite observations and harmonized to 13:00 local solar time using physically-based algorithms. Generated by DLR's TIMELINE project, this dataset provides consistent, cloud-free LST measurements from the early 1980s to present for climate and environmental change research.
#> 49   WorldClim V1 Bioclim provides bioclimatic variables that are derived from the monthly temperature and rainfall in order to generate more biologically meaningful values. The bioclimatic variables represent annual trends (e.g., mean annual temperature, annual precipitation), seasonality (e.g., annual range in temperature and precipitation), and extreme or limiting environmental factors (e.g., temperature of the coldest and warmest month, and precipitation of the wet and dry quarters). The bands scheme follows that of ANUCLIM, except that for temperature seasonality the standard deviation was use
#> 50                                                                                                                                                                                                      Analysis of temperature, humidity, wind, pressure, radiation, pollen concentration and other meteorological variables at 1 km grid resolution, generated by the KENDA-CH1 data assimilation system. The dataset also includes KENDA-CH1 1-hour First Guess estimates for precipitation, radiation and other variables. Analyses and First Guess estimates are updated hourly and are available for the last 24 hours.
#> 51                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           CHELSA Climatologies Projections
#> 52                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           SPECTRE: 1_13 Livestock wet biomass. Provided by University of Helsinki, Luomus. Scale: 1 km x 1 km. Coordinate systems: WGS-84.
#> 53                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                SPECTRE: 2_2 Forest loss trend. Provided by University of Helsinki, Luomus. Scale: 1 km x 1 km. Coordinate systems: WGS-84.
#> 54   The Earth Timelapse dataset provides a four-decade visual record of planetary change spanning from 1984 to 2022. Synthesized by Google from petabytes of spaceborne observations acquired by NASA/USGS Landsat missions (Landsat 4, 5, 7, 8, and 9) and ESA's Copernicus Sentinel-2 constellation, the dataset is offered as annual mosaics for visual interpretation. The annual mosaics are globally complete, gap-filled, and water-masked visual basemaps that power the public Google Earth Timelapse interactive viewer. Pre-1999 observation voids are smoothly reconstructed using pixel-wise temporal linear re
#> 55                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              HGT SRTM DTM provided by ESA.
#> 56                                                                                                                                                                                                                                                                                                                                                                                      Chip-level SSL4EO-S12 DINO ViT-S/16 embeddings from sentinel2-quarterly-mosaics-v7 (native-CRS stack). Parquet objects live under s3://ei-ssl4eo-embeddings/ssl4eo_quarterly_embeddings_v7/. Temporary collection id; may be renamed.
#>    in_biodiversity_catalogue year_flag  core
#> 1                      FALSE           FALSE
#> 2                      FALSE           FALSE
#> 3                      FALSE           FALSE
#> 4                      FALSE           FALSE
#> 5                      FALSE           FALSE
#> 6                      FALSE            TRUE
#> 7                      FALSE            TRUE
#> 8                      FALSE            TRUE
#> 9                      FALSE            TRUE
#> 10                     FALSE            TRUE
#> 11                     FALSE            TRUE
#> 12                     FALSE            TRUE
#> 13                     FALSE            TRUE
#> 14                     FALSE            TRUE
#> 15                     FALSE           FALSE
#> 16                     FALSE           FALSE
#> 17                     FALSE            TRUE
#> 18                     FALSE            TRUE
#> 19                     FALSE           FALSE
#> 20                     FALSE            TRUE
#> 21                     FALSE            TRUE
#> 22                     FALSE            TRUE
#> 23                     FALSE            TRUE
#> 24                     FALSE            TRUE
#> 25                     FALSE            TRUE
#> 26                     FALSE            TRUE
#> 27                     FALSE            TRUE
#> 28                     FALSE            TRUE
#> 29                     FALSE            TRUE
#> 30                     FALSE            TRUE
#> 31                     FALSE            TRUE
#> 32                     FALSE            TRUE
#> 33                     FALSE            TRUE
#> 34                     FALSE            TRUE
#> 35                     FALSE            TRUE
#> 36                     FALSE            TRUE
#> 37                     FALSE            TRUE
#> 38                     FALSE            TRUE
#> 39                     FALSE            TRUE
#> 40                     FALSE            TRUE
#> 41                     FALSE            TRUE
#> 42                     FALSE            TRUE
#> 43                     FALSE            TRUE
#> 44                     FALSE            TRUE
#> 45                     FALSE            TRUE
#> 46                     FALSE            TRUE
#> 47                     FALSE            TRUE
#> 48                     FALSE            TRUE
#> 49                     FALSE            TRUE
#> 50                     FALSE            TRUE
#> 51                     FALSE            TRUE
#> 52                     FALSE            TRUE
#> 53                     FALSE            TRUE
#> 54                     FALSE            TRUE
#> 55                     FALSE            TRUE
#> 56                     FALSE            TRUE
```
