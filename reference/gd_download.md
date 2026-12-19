# Download the full catalogue

Downloads a catalogue release from Zenodo into the user cache, checks
the MD5 checksum and makes the release the default for
[`gd_catalogue()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_catalogue.md).
With `items = TRUE` the file of series items (the scenes, tiles,
stations and per-place files of each series entry, read by
[`gd_items()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_items.md))
is downloaded too. Each file is needed once per release; later sessions
read the cached copies. A cached file whose checksum does not match the
release is downloaded again.

## Usage

``` r
gd_download(version = NULL, items = FALSE, force = FALSE, quiet = FALSE)
```

## Arguments

- version:

  Release version, as listed by
  [`gd_releases()`](https://ehsanrahimi666.github.io/geodatacat/reference/gd_releases.md);
  the latest release by default.

- items:

  Logical. Also download the series items.

- force:

  Download again even when the release is already cached.

- quiet:

  Suppress progress messages.

## Value

The path of the cached catalogue file, invisibly.

## Examples

``` r
if (FALSE) { # \dontrun{
gd_download()
cat <- gd_catalogue()
nrow(cat)
} # }
```
