#' Catalogue releases available for download
#'
#' Lists the catalogue releases deposited on Zenodo, with the DOI, the
#' download addresses, sizes and MD5 checksums of the catalogue file and of
#' the file of series items.
#'
#' @return A data frame with one row per release and the columns `version`,
#'   `date`, `doi`, `url`, `bytes`, `md5`, `items_url`, `items_bytes`,
#'   `items_md5`, `entries` and `core_entries`.
#' @examples
#' gd_releases()
#' @export
gd_releases <- function() {
  path <- system.file("extdata", "releases.csv", package = "geodatacat", mustWork = TRUE)
  utils::read.csv(path, stringsAsFactors = FALSE, colClasses = "character")
}

#' Download the full catalogue
#'
#' Downloads a catalogue release from Zenodo into the user cache, checks the
#' MD5 checksum and makes the release the default for [gd_catalogue()]. With
#' `items = TRUE` the file of series items (the scenes, tiles, stations and
#' per-place files of each series entry, read by [gd_items()]) is downloaded
#' too. Each file is needed once per release; later sessions read the cached
#' copies. A cached file whose checksum does not match the release is
#' downloaded again.
#'
#' @param version Release version, as listed by [gd_releases()]; the latest
#'   release by default.
#' @param items Logical. Also download the series items.
#' @param force Download again even when the release is already cached.
#' @param quiet Suppress progress messages.
#' @return The path of the cached catalogue file, invisibly.
#' @examples
#' \dontrun{
#' gd_download()
#' cat <- gd_catalogue()
#' nrow(cat)
#' }
#' @export
gd_download <- function(version = NULL, items = FALSE, force = FALSE, quiet = FALSE) {
  rel <- gd_releases()
  if (!nrow(rel)) stop("No release is listed in this version of the package.", call. = FALSE)
  if (is.null(version)) version <- rel$version[nrow(rel)]
  r <- rel[rel$version == version, , drop = FALSE]
  if (nrow(r) != 1) stop("Unknown release: ", version, call. = FALSE)
  dir <- tools::R_user_dir("geodatacat", "cache")
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  dest <- fetch_release_file(r$url, r$md5, r$bytes, file.path(dir, "catalogue.csv.gz"), version, force, quiet)
  writeLines(c(r$md5, version, r$doi), file.path(dir, "release.txt"))
  .gd_cache$catalogue_key <- NULL
  if (items) {
    fetch_release_file(r$items_url, r$items_md5, r$items_bytes, file.path(dir, "series_items.csv.gz"), version,
                       force, quiet)
    .gd_cache$items_key <- NULL
  }
  invisible(dest)
}

#' Download one release file unless a copy with the right checksum is cached
#' @noRd
fetch_release_file <- function(url, md5, bytes, dest, version, force, quiet) {
  if (!force && file.exists(dest) && identical(unname(tools::md5sum(dest)), md5)) {
    if (!quiet) message(basename(dest), " of release ", version, " is already cached.")
    return(dest)
  }
  tmp <- tempfile(fileext = ".csv.gz")
  on.exit(unlink(tmp), add = TRUE)
  old <- options(timeout = max(1800, getOption("timeout")))
  on.exit(options(old), add = TRUE)
  if (!quiet) message("Downloading ", basename(dest), " of release ", version, " (", round(as.numeric(bytes) / 1e6),
                      " MB) from ", url)
  utils::download.file(url, tmp, mode = "wb", quiet = quiet)
  if (!identical(unname(tools::md5sum(tmp)), md5)) {
    stop("The downloaded file does not match the release checksum; try again.", call. = FALSE)
  }
  file.copy(tmp, dest, overwrite = TRUE)
  if (!quiet) message("Cached at ", dest)
  dest
}

#' Items of series entries
#'
#' Returns the items (scenes, tiles, stations, years or per-place files) of
#' series entries: each item with its source, identifier, DOI, title, link
#' and year. Series group the records of one product or publisher (see
#' [gd_vocabulary()] for the rules). The full list of items is read from the
#' file downloaded with `gd_download(items = TRUE)`; without it, the example
#' items shipped with the package are used.
#'
#' @param x Entry identifiers (such as `"GDC0012345"`) or a data frame of
#'   catalogue entries (its series entries are used).
#' @param path Optional path to a series-items file.
#' @return A data frame with the columns `entry_id`, `source`, `source_id`,
#'   `doi`, `title`, `link` and `year`.
#' @examples
#' cat <- gd_catalogue()
#' series <- cat[cat$record_class == "series", ]
#' head(gd_items(series$entry_id[1]))
#' @export
gd_items <- function(x, path = NULL) {
  ids <- if (is.data.frame(x)) {
    check_columns(x, c("entry_id", "record_class"), "gd_items()")
    x$entry_id[x$record_class == "series"]
  } else {
    x
  }
  if (!is.character(ids) || anyNA(ids)) stop("`x` must be entry identifiers or a data frame of entries.", call. = FALSE)
  if (is.null(path)) {
    cached <- file.path(tools::R_user_dir("geodatacat", "cache"), "series_items.csv.gz")
    path <- if (file.exists(cached)) cached else {
      message("Reading the example series items shipped with the package; download all items once with ",
              "gd_download(items = TRUE).")
      system.file("extdata", "series_items_example.csv.gz", package = "geodatacat", mustWork = TRUE)
    }
  }
  key <- paste(normalizePath(path), file.mtime(path))
  if (!identical(.gd_cache$items_key, key)) {
    .gd_cache$items <- read_table_file(path)
    .gd_cache$items_key <- key
  }
  it <- .gd_cache$items
  out <- it[it$entry_id %in% ids, , drop = FALSE]
  missing <- setdiff(ids, out$entry_id)
  if (length(missing)) message(length(missing), " of the entries have no items in this file (not series entries).")
  rownames(out) <- NULL
  out
}
