# Find catalogue entries by DOI

Looks up DOIs among the dataset DOIs of the catalogue, the DOIs of their
versions, copies and parts, and the DOIs of related articles, so that
the datasets of a published article can be found from the article's DOI.
Series entries list their items in
[`gd_items()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_items.md);
item DOIs are not searched here.

## Usage

``` r
gd_doi(doi, data = gd_catalogue())
```

## Arguments

- doi:

  One or more DOIs, with or without a `https://doi.org/`, `doi.org/` or
  `doi:` prefix; DOIs are compared without regard to case.

- data:

  A catalogue data frame, by default
  [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).

## Value

A data frame of the matching entries with `doi_query` (the DOI looked
up) and `doi_role` ("dataset", "version or part" or "related article")
added; an entry found by several DOIs appears once per DOI.

## Examples

``` r
cat <- gd_catalogue()
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
gd_doi(cat$doi[1], data = cat)
#>     entry_id                                                 title
#> 1 GDC0000407 Data Collected with Package Delivery Quadcopter Drone
#>                                  link                 doi
#> 1 https://doi.org/10.1184/r1/12683453 10.1184/r1/12683453
#>                                  member_dois n_records record_class source_type
#> 1 10.1184/r1/12683453;10.1184/r1/12683453.v1         2      dataset  repository
#>    sources                       host also_listed_in                  publisher
#> 1 datacite Carnegie Mellon University                Carnegie Mellon University
#>        client year
#> 1 cmu.kilthub 2021
#>                                                                                        creators
#> 1 Rodrigues, Thiago A.; Patrikar, Jay; Choudhry, Arnav; Feldgoise, Jacob; Arcot, Vaibhav et al.
#>                                                                      keywords
#> 1 150701 Air Transportation and Freight Services; FOS: Economics and business
#>                         themes       theme_basis            data_types
#> 1 transport and infrastructure title or keywords aerial or UAV imagery
#>          data_kind platforms resolution_m resolution_class period_start
#> 1 layer or product       UAV           12         10-100 m           NA
#>   period_end     extent regions region_basis west south east north
#> 1         NA not stated                        NA    NA   NA    NA
#>   licence_class  access_route related_paper_dois citations views downloads
#> 1   CC BY (any) open download                            2    69        13
#>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                description
#> 1 This experiment was performed in order to empirically measure the energy use of small, electric Unmanned Aerial Vehicles (UAVs). We autonomously direct a DJI ® Matrice 100 (M100) drone to take off, carry a range of payload weights on a triangular flight pattern, and land. Between flights, we varied specified parameters through a set of discrete options, payload of 0 , 250 g and 500 g; altitude during cruise of 25 m, 50 m, 75 m and 100 m; and speed during cruise of 4 m/s, 6 m/s, 8 m/s, 10 m/s and 12 m/s. We simultaneously collect data from a broad array of on-board sensors. The onboard sensors 
#>   in_biodiversity_catalogue year_flag core           doi_query doi_role
#> 1                     FALSE           TRUE 10.1184/r1/12683453  dataset
```
