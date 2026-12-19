# Map the bounding boxes of catalogue entries

Draws the bounding boxes of entries on a world map (longitude and
latitude, with country outlines from Natural Earth 1:110m), so that the
places covered by search results can be seen at a glance. Boxes smaller
than `min_size` degrees are drawn as points. Boxes that cross the
antimeridian are drawn in two parts.

## Usage

``` r
gd_map(
  x,
  max = 5000,
  global = FALSE,
  col = "#1B7F79",
  min_size = 0.5,
  main = NULL,
  file = NULL
)
```

## Arguments

- x:

  A data frame from
  [`gd_search()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_search.md),
  [`gd_filter()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_filter.md)
  or
  [`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).

- max:

  Maximum number of entries drawn (the first `max` rows).

- global:

  Logical. Also draw entries whose box spans the whole world.

- col:

  Colour of the boxes and points.

- min_size:

  Boxes narrower and lower than this (in degrees) are drawn as points.

- main:

  Title of the map.

- file:

  Optional PNG file to draw into (2,000 by 1,000 pixels).

## Value

A data frame of the boxes drawn (`entry_id`, `west`, `south`, `east`,
`north`), invisibly.

## Examples

``` r
cat <- gd_catalogue()
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
lidar <- gd_filter(cat, type = "lidar or point cloud")
gd_map(lidar, main = "Lidar and point-cloud datasets")
```
