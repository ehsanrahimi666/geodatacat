# Citation records for catalogue entries

Writes one RIS (for EndNote, Zotero and Mendeley) or BibTeX record per
entry. Creators are taken from the `creators` column ("Surname, Given"
or "Given Surname", separated by semicolons; a trailing "et al." becomes
"and others" in BibTeX); entries without creators are credited to their
publisher. Series entries are cited as the series of their publisher;
cite the items used
([`gd_items()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_items.md))
where they have their own DOIs.

## Usage

``` r
gd_cite(x, format = c("ris", "bibtex"), file = NULL)
```

## Arguments

- x:

  A data frame of catalogue entries.

- format:

  "ris" or "bibtex".

- file:

  Optional file path. If given, the records are written there in UTF-8
  and the path is returned invisibly.

## Value

A character vector of citation lines, or the file path (invisibly).

## Examples

``` r
cat <- gd_catalogue()
#> Reading the example subset shipped with the package; download the full catalogue once with gd_download().
cat(gd_cite(cat[1:2, ], "bibtex"), sep = "\n")
#> @misc{GDC0000407,
#>   title = {Data Collected with Package Delivery Quadcopter Drone},
#>   author = {Rodrigues, Thiago A. and Patrikar, Jay and Choudhry, Arnav and Feldgoise, Jacob and Arcot, Vaibhav and others},
#>   year = {2021},
#>   publisher = {Carnegie Mellon University},
#>   doi = {10.1184/r1/12683453},
#>   url = {https://doi.org/10.1184/r1/12683453}
#> }
#> @misc{GDC0000548,
#>   title = {ATLANTIC\_CH05\_Product\_6 / Spatial layer of relative annually averaged sea level trend (in mm/year) for period of 100 years},
#>   author = {{Irish Marine Institute} and AISBL, EuroGOOS},
#>   year = {2010},
#>   publisher = {EMODnet Atlantic Checkpoint},
#>   doi = {10.12770/01c1b4d6-7fa4-4f57-9999-38a8c2fcf7ff},
#>   url = {https://doi.org/10.12770/01c1b4d6-7fa4-4f57-9999-38a8c2fcf7ff}
#> }
```
