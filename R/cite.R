#' Citation records for catalogue entries
#'
#' Writes one RIS (for EndNote, Zotero and Mendeley) or BibTeX record per
#' entry. Creators are taken from the `creators` column ("Surname, Given" or
#' "Given Surname", separated by semicolons; a trailing "et al." becomes "and
#' others" in BibTeX); entries without creators are credited to their
#' publisher. Series entries are cited as the series of their publisher; cite
#' the items used ([gd_items()]) where they have their own DOIs.
#'
#' @param x A data frame of catalogue entries.
#' @param format "ris" or "bibtex".
#' @param file Optional file path. If given, the records are written there in
#'   UTF-8 and the path is returned invisibly.
#' @return A character vector of citation lines, or the file path (invisibly).
#' @examples
#' cat <- gd_catalogue()
#' cat(gd_cite(cat[1:2, ], "bibtex"), sep = "\n")
#' @export
gd_cite <- function(x, format = c("ris", "bibtex"), file = NULL) {
  format <- match.arg(format)
  check_entries(x, "gd_cite()")
  v <- lapply(stats::setNames(nm = c("creators", "title", "year", "host", "publisher", "doi", "link", "entry_id")),
              function(name) if (name %in% names(x)) chr(x[[name]]) else rep("", nrow(x)))
  creators <- ifelse(nzchar(v$creators), v$creators, v$publisher)
  etal <- grepl("\\s*et al\\.?$", creators)
  authors <- strsplit(sub("\\s*et al\\.?$", "", creators), ";\\s*")
  pub <- ifelse(nzchar(v$host), v$host, v$publisher)
  recs <- vapply(seq_len(nrow(x)), function(i) {
    au <- trimws(authors[[i]])
    au <- au[grepl("[[:alpha:]]", au)]
    au <- strip_titles(au)
    org <- is_organisation(au) | !nzchar(v$creators[i])
    if (format == "ris") {
      lines <- c("TY  - DATA",
                 paste0("TI  - ", v$title[i]),
                 if (length(au)) paste0("AU  - ", ifelse(org, paste0(au, ","), surname_first(au))),
                 if (nzchar(v$year[i])) paste0("PY  - ", v$year[i]),
                 if (nzchar(pub[i])) paste0("PB  - ", pub[i]),
                 if (nzchar(v$doi[i])) paste0("DO  - ", v$doi[i]),
                 paste0("UR  - ", v$link[i]),
                 "ER  - ", "")
    } else {
      names <- ifelse(org, paste0("{", bib_escape(au), "}"), bib_escape(surname_first(au)))
      if (etal[i]) names <- c(names, "others")
      lines <- c(paste0("@misc{", v$entry_id[i], ","),
                 paste0("  title = {", bib_escape(v$title[i]), "},"),
                 if (length(names)) paste0("  author = {", paste(names, collapse = " and "), "},"),
                 if (nzchar(v$year[i])) paste0("  year = {", v$year[i], "},"),
                 if (nzchar(pub[i])) paste0("  publisher = {", bib_escape(pub[i]), "},"),
                 if (nzchar(v$doi[i])) paste0("  doi = {", gsub("[{}]", "", v$doi[i]), "},"),
                 paste0("  url = {", gsub("[{}]", "", v$link[i]), "}"),
                 "}", "")
    }
    paste(lines, collapse = "\n")
  }, character(1))
  out <- as.character(unlist(strsplit(recs, "\n", fixed = TRUE)))
  if (is.null(file)) return(out)
  con <- file(file, open = "wb")
  on.exit(close(con), add = TRUE)
  writeLines(enc2utf8(out), con, useBytes = TRUE)
  invisible(file)
}

#' Export catalogue entries
#'
#' Writes entries as a table (CSV or tab-separated), as citation records (RIS
#' or BibTeX, see [gd_cite()]) or as GeoJSON, in which each entry with a
#' bounding box is a polygon feature carrying its main fields, for use in GIS
#' software.
#'
#' @param x A data frame of catalogue entries.
#' @param file Output file. The format is taken from its extension (`.csv`,
#'   `.tsv`, `.txt`, `.ris`, `.bib`, `.geojson` or `.json`) unless `format` is
#'   given.
#' @param format "csv", "tsv", "ris", "bibtex" or "geojson".
#' @return The file path, invisibly.
#' @examples
#' cat <- gd_catalogue()
#' f <- tempfile(fileext = ".geojson")
#' gd_export(gd_filter(cat, type = "elevation model"), f)
#' @export
gd_export <- function(x, file, format = NULL) {
  check_entries(x, "gd_export()")
  if (is.null(format)) {
    ext <- tolower(tools::file_ext(file))
    format <- switch(ext, csv = "csv", tsv = "tsv", txt = "tsv", ris = "ris", bib = "bibtex", geojson = "geojson",
                     json = "geojson",
                     stop("Give `format`: the extension of `file` is not .csv, .tsv, .txt, .ris, .bib or .geojson.",
                          call. = FALSE))
  }
  format <- match.arg(format, c("csv", "tsv", "ris", "bibtex", "geojson"))
  if (format %in% c("ris", "bibtex")) {
    gd_cite(x, format = format, file = file)
  } else if (format == "geojson") {
    write_geojson(x, file)
  } else {
    utils::write.table(x, file, sep = if (format == "csv") "," else "\t", row.names = FALSE, na = "",
                       qmethod = "double", fileEncoding = "UTF-8")
  }
  invisible(file)
}

#' GeoJSON FeatureCollection of the bounding boxes of entries
#' @noRd
write_geojson <- function(x, file) {
  check_columns(x, c("west", "south", "east", "north"), "gd_export()")
  iv <- lon_intervals(as_num(x$west), as_num(x$east))
  s <- as_num(x$south)
  n <- as_num(x$north)
  keep <- which(!is.na(iv$a1) & !is.na(s) & !is.na(n))
  props <- intersect(c("entry_id", "title", "link", "doi", "record_class", "n_records", "host", "year", "themes",
                       "data_types", "resolution_m", "period_start", "period_end", "licence_class", "access_route"),
                     names(x))
  ring <- function(a, b, s0, n0) list(list(c(a, s0), c(b, s0), c(b, n0), c(a, n0), c(a, s0)))
  feats <- lapply(keep, function(i) {
    geom <- if (is.na(iv$a2[i])) {
      list(type = "Polygon", coordinates = ring(iv$a1[i], iv$b1[i], s[i], n[i]))
    } else {
      list(type = "MultiPolygon", coordinates = list(ring(iv$a1[i], iv$b1[i], s[i], n[i]),
                                                       ring(iv$a2[i], iv$b2[i], s[i], n[i])))
    }
    p <- lapply(props, function(cn) {
      v <- x[[cn]][i]
      if (is.na(v) || identical(v, "")) NULL else v
    })
    names(p) <- props
    list(type = "Feature", geometry = geom, properties = p[!vapply(p, is.null, logical(1))])
  })
  fc <- list(type = "FeatureCollection", features = feats)
  json <- jsonlite::toJSON(fc, auto_unbox = TRUE, digits = NA, null = "null")
  con <- file(file, open = "wb")
  on.exit(close(con), add = TRUE)
  writeLines(enc2utf8(as.character(json)), con, useBytes = TRUE)
  if (length(keep) < nrow(x)) message(nrow(x) - length(keep), " entries without a bounding box were not written.")
  invisible(file)
}
