#' Load the catalogue of geospatial datasets
#'
#' Reads a catalogue release (one row per dataset, collection or series). The
#' full release is downloaded once with [gd_download()] (or registered from a
#' local copy with [gd_set_catalogue()]) and read from the user cache
#' afterwards. Without a cached release, the example subset shipped with the
#' package is read and a message says so.
#'
#' Columns that hold several values (`themes`, `data_types`, `platforms`,
#' `regions`, `member_dois`, `related_paper_dois`, `sources`) separate them
#' with semicolons; a semicolon inside a DOI is written as `%3B`, as in DOI
#' links. [gd_vocabulary()] lists the values of the classified columns with
#' their definitions. Bounding boxes (`west`, `south`, `east`,
#' `north`) are in decimal degrees as published by the source; some sources
#' give longitudes from 0 to 360, which [gd_filter()] and [gd_map()] handle.
#'
#' @param path Optional path to a catalogue CSV file (plain or
#'   gzip-compressed).
#' @return A data frame with one row per entry. Numeric columns (`n_records`,
#'   `year`, `resolution_m`, `period_start`, `period_end`, `west`, `south`,
#'   `east`, `north`, `citations`, `views`, `downloads`) are numbers and `core`
#'   and `in_biodiversity_catalogue` are logical.
#' @examples
#' cat <- gd_catalogue()
#' nrow(cat)
#' table(cat$record_class)
#' @export
gd_catalogue <- function(path = NULL) {
  if (is.null(path)) {
    cached <- file.path(tools::R_user_dir("geodatacat", "cache"), "catalogue.csv.gz")
    if (file.exists(cached)) {
      path <- cached
    } else {
      path <- system.file("extdata", "catalogue_example.csv.gz", package = "geodatacat", mustWork = TRUE)
      message("Reading the example subset shipped with the package; download the full catalogue once with gd_download().")
    }
  }
  if (!file.exists(path)) stop("File not found: ", path, call. = FALSE)
  key <- paste(normalizePath(path), file.mtime(path))
  if (identical(.gd_cache$catalogue_key, key)) return(.gd_cache$catalogue)
  x <- read_table_file(path)
  for (cn in c("n_records", "year", "resolution_m", "period_start", "period_end", "west", "south", "east", "north",
               "citations", "views", "downloads")) {
    if (cn %in% names(x)) x[[cn]] <- as_num(x[[cn]])
  }
  for (cn in c("core", "in_biodiversity_catalogue")) {
    if (cn %in% names(x)) x[[cn]] <- x[[cn]] %in% c(TRUE, "TRUE", "True", "true")
  }
  .gd_cache$catalogue_key <- key
  .gd_cache$catalogue <- x
  x
}

#' Read a CSV file of the catalogue or its series items, with data.table when it is installed
#'
#' data.table::fread() reads gzip files only when R.utils is installed; without
#' R.utils the file is first decompressed to a temporary file with base R.
#' @noRd
read_table_file <- function(path) {
  if (requireNamespace("data.table", quietly = TRUE)) {
    if (grepl("\\.gz$", path, ignore.case = TRUE) && !requireNamespace("R.utils", quietly = TRUE)) {
      plain <- tempfile(fileext = ".csv")
      on.exit(unlink(plain), add = TRUE)
      path <- gunzip_file(path, plain)
    }
    x <- data.table::fread(path, colClasses = "character", encoding = "UTF-8", na.strings = NULL, showProgress = FALSE)
    x <- as.data.frame(x, stringsAsFactors = FALSE)
  } else {
    x <- utils::read.csv(path, stringsAsFactors = FALSE, colClasses = "character", na.strings = character(0),
                         encoding = "UTF-8")
  }
  x
}

#' Decompress a gzip file with base R, in chunks
#' @noRd
gunzip_file <- function(from, to) {
  con_in <- gzfile(from, "rb")
  on.exit(close(con_in), add = TRUE)
  con_out <- file(to, "wb")
  on.exit(close(con_out), add = TRUE)
  repeat {
    chunk <- readBin(con_in, "raw", n = 1e7)
    if (length(chunk) == 0) break
    writeBin(chunk, con_out)
  }
  to
}

#' Register a full catalogue release
#'
#' Copies a catalogue file, or downloads it from a URL, into the user cache so
#' that [gd_catalogue()] reads it by default. [gd_download()] does the same for
#' the releases deposited on Zenodo and checks their checksums.
#'
#' @param source Path or URL of the catalogue release (`catalogue.csv.gz`).
#' @return The path of the cached file, invisibly.
#' @examples
#' \dontrun{
#' gd_set_catalogue("catalogue.csv.gz")
#' }
#' @export
gd_set_catalogue <- function(source) {
  if (!is.character(source) || length(source) != 1L || is.na(source)) {
    stop("`source` must be one path or URL.", call. = FALSE)
  }
  dir <- tools::R_user_dir("geodatacat", "cache")
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  dest <- file.path(dir, "catalogue.csv.gz")
  if (grepl("^https?://", source)) {
    utils::download.file(source, dest, mode = "wb", quiet = TRUE)
  } else {
    if (!file.exists(source)) stop("File not found: ", source, call. = FALSE)
    file.copy(source, dest, overwrite = TRUE)
  }
  writeLines(c(unname(tools::md5sum(dest)), "registered copy", source), file.path(dir, "release.txt"))
  .gd_cache$catalogue_key <- NULL
  invisible(dest)
}

#' Values of the classified columns
#'
#' Lists the values used in the classified columns of the catalogue (themes,
#' data types, data kinds, platforms, resolution classes, extents, regions,
#' licence classes, access routes, record classes and source types) with their
#' definitions, and the search aliases understood by [gd_search()].
#'
#' @param field Optional name of one column (for example `"themes"`).
#' @return A data frame with the columns `field`, `value` and `definition`.
#' @examples
#' gd_vocabulary("themes")
#' gd_vocabulary("data_types")
#' @export
gd_vocabulary <- function(field = NULL) {
  v <- utils::read.csv(system.file("extdata", "vocabulary.csv", package = "geodatacat", mustWork = TRUE),
                       stringsAsFactors = FALSE, encoding = "UTF-8")
  if (!is.null(field)) {
    if (!is.character(field) || length(field) != 1L || !field %in% v$field) {
      stop("`field` must be one of: ", paste(unique(v$field), collapse = ", "), call. = FALSE)
    }
    v <- v[v$field == field, , drop = FALSE]
    rownames(v) <- NULL
  }
  v
}
