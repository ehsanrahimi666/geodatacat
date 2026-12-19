#' Filter catalogue entries
#'
#' Narrows a catalogue, or the results of [gd_search()], by theme, data type,
#' platform, place, bounding box, spatial resolution, time, source, licence
#' and access. Arguments left `NULL` are not used; values within one argument
#' are alternatives (any of them), different arguments must all hold.
#' `gd_vocabulary()` lists the values of each classified column.
#'
#' Bounding boxes are compared on the sphere's longitude circle: boxes that
#' cross the antimeridian (west greater than east) and longitudes given from 0
#' to 360 are handled. Entries without a bounding box are left out by `bbox`
#' and `point`; use `region` or `extent` to keep them.
#'
#' @param x A data frame from [gd_search()], [gd_filter()] or
#'   [gd_catalogue()].
#' @param theme Themes, such as `"terrain and elevation"`.
#' @param type Data types, such as `"satellite product"` or `"lidar or point
#'   cloud"`.
#' @param kind Data kinds: `"layer or product"`, `"observation network"` or
#'   `"site or campaign data"`.
#' @param platform Platforms or sensors, such as `"Sentinel-2"` or `"UAV"`.
#' @param region Continents, or `"oceans"` for entries that cover only seas.
#' @param extent Extent classes: `"global"`, `"multi-continent"`,
#'   `"regional"` or `"not stated"`.
#' @param bbox A bounding box `c(west, south, east, north)` in decimal
#'   degrees.
#' @param bbox_mode How entries relate to `bbox`: `"intersects"` (default),
#'   `"within"` (entries inside the box) or `"contains"` (entries that cover
#'   the whole box, such as global or regional layers for a study area).
#' @param point A location `c(longitude, latitude)`: entries whose bounding box
#'   contains it.
#' @param resolution Range of spatial resolution in metres, `c(finest,
#'   coarsest)`; entries without a stated resolution are left out.
#' @param years Range of publication years, `c(first, last)`.
#' @param period Range of years that the data should cover, `c(first, last)`:
#'   entries whose time coverage overlaps it.
#' @param source_type Source types: `"repository"`, `"agency catalogue"`,
#'   `"cloud platform"`, `"data portal"`, `"specialist archive"`, `"data
#'   paper"` or `"reference resource"`.
#' @param source Harvested sources, such as `"datacite"`, `"cmr"`,
#'   `"earth_engine"` or `"data_europa_eu"` (any of the sources that list an
#'   entry).
#' @param host Regular expression matched against the host, publisher and the
#'   other hosts listing the entry (for example `"Zenodo|PANGAEA"`).
#' @param licence Licence classes, such as `"CC BY (any)"`.
#' @param open_licence Logical. Keep only entries under CC0, public-domain, CC
#'   BY or other open licences.
#' @param access Access routes, such as `"open download"` or `"cloud
#'   platform"`.
#' @param record_class Record classes: `"dataset"`, `"series"`,
#'   `"supplement"` or `"reference resource"`.
#' @param core Logical. Keep only the core set (datasets and series that are
#'   layers, products or observation networks).
#' @param has_doi `NULL`, `TRUE` (entries with a DOI) or `FALSE` (without).
#' @param biodiversity `NULL`, `TRUE` (entries also listed in the biodiversity
#'   catalogue) or `FALSE` (entries not listed there).
#' @param text,exclude Regular expressions that the title, keywords or
#'   description must, or must not, match.
#' @return The entries that pass every filter, in their original order.
#' @examples
#' cat <- gd_catalogue()
#' # gridded climate data at 1 km or finer
#' gd_filter(cat, theme = "climate and weather", type = "gridded data", resolution = c(0, 1000))
#' # layers that cover the whole of Korea
#' gd_filter(cat, bbox = c(124, 33, 131, 39), bbox_mode = "contains", core = TRUE)
#' # open data for a point in the Alps
#' gd_filter(cat, point = c(10.5, 46.5), open_licence = TRUE)
#' @export
gd_filter <- function(x, theme = NULL, type = NULL, kind = NULL, platform = NULL, region = NULL, extent = NULL,
                      bbox = NULL, bbox_mode = c("intersects", "within", "contains"), point = NULL,
                      resolution = NULL, years = NULL, period = NULL, source_type = NULL, source = NULL,
                      host = NULL, licence = NULL, open_licence = FALSE, access = NULL, record_class = NULL,
                      core = FALSE, has_doi = NULL, biodiversity = NULL, text = NULL, exclude = NULL) {
  check_entries(x, "gd_filter()")
  bbox_mode <- match.arg(bbox_mode)
  chars <- list(theme = theme, type = type, kind = kind, platform = platform, region = region, extent = extent,
                source_type = source_type, source = source, host = host, licence = licence, access = access,
                record_class = record_class, text = text, exclude = exclude)
  for (nm in names(chars)) {
    v <- chars[[nm]]
    if (!is.null(v) && (!is.character(v) || !length(v) || anyNA(v))) {
      stop("`", nm, "` must be NULL or a character vector without missing values.", call. = FALSE)
    }
  }
  for (nm in c("open_licence", "core")) {
    v <- get(nm)
    if (!is.logical(v) || length(v) != 1L || is.na(v)) stop("`", nm, "` must be TRUE or FALSE.", call. = FALSE)
  }
  for (nm in c("has_doi", "biodiversity")) {
    v <- get(nm)
    if (!is.null(v) && (!is.logical(v) || length(v) != 1L || is.na(v))) {
      stop("`", nm, "` must be NULL, TRUE or FALSE.", call. = FALSE)
    }
  }
  pair <- function(v, nm, what) {
    if (!is.null(v) && (!is.numeric(v) || length(v) != 2L || anyNA(v))) stop("`", nm, "` must be two numbers: ", what, ".", call. = FALSE)
  }
  pair(resolution, "resolution", "the finest and the coarsest resolution in metres")
  pair(years, "years", "the first and the last publication year")
  pair(period, "period", "the first and the last year to be covered")
  pair(point, "point", "longitude and latitude")
  if (!is.null(bbox) && (!is.numeric(bbox) || length(bbox) != 4L || anyNA(bbox) || bbox[2] > bbox[4])) {
    stop("`bbox` must be four numbers: west, south, east and north (south not above north).", call. = FALSE)
  }
  for (nm in c("host", "text", "exclude")) if (!is.null(chars[[nm]])) check_regex(paste(chars[[nm]], collapse = "|"), nm)
  n <- nrow(x)
  keep <- rep(TRUE, n)
  col <- function(name) {
    if (!name %in% names(x)) stop("gd_filter() needs the column ", name, ", which the data do not have.", call. = FALSE)
    x[[name]]
  }
  if (!is.null(theme)) keep <- keep & has_any(col("themes"), theme)
  if (!is.null(type)) keep <- keep & has_any(col("data_types"), type)
  if (!is.null(kind)) keep <- keep & chr(col("data_kind")) %in% kind
  if (!is.null(platform)) keep <- keep & has_any(col("platforms"), platform)
  if (!is.null(region)) keep <- keep & has_any(col("regions"), region)
  if (!is.null(extent)) keep <- keep & chr(col("extent")) %in% extent
  if (!is.null(source_type)) keep <- keep & chr(col("source_type")) %in% source_type
  if (!is.null(source)) keep <- keep & has_any(col("sources"), source)
  if (!is.null(host)) {
    h <- paste(chr(col("host")), chr(col("publisher")), chr(if ("also_listed_in" %in% names(x)) x$also_listed_in else ""))
    keep <- keep & grepl(paste(host, collapse = "|"), h, ignore.case = TRUE, perl = TRUE)
  }
  if (!is.null(licence)) keep <- keep & chr(col("licence_class")) %in% licence
  if (open_licence) keep <- keep & chr(col("licence_class")) %in% c("CC0 or public domain", "CC BY (any)", "other open licence")
  if (!is.null(access)) keep <- keep & chr(col("access_route")) %in% access
  if (!is.null(record_class)) keep <- keep & chr(col("record_class")) %in% record_class
  if (core) keep <- keep & (col("core") %in% c(TRUE, "TRUE", "True"))
  if (!is.null(has_doi)) keep <- keep & (nzchar(chr(col("doi"))) == has_doi)
  if (!is.null(biodiversity)) {
    keep <- keep & ((col("in_biodiversity_catalogue") %in% c(TRUE, "TRUE", "True")) == biodiversity)
  }
  if (!is.null(resolution)) {
    r <- as_num(col("resolution_m"))
    keep <- keep & !is.na(r) & r >= min(resolution) & r <= max(resolution)
  }
  if (!is.null(years)) {
    y <- as_num(col("year"))
    keep <- keep & !is.na(y) & y >= min(years) & y <= max(years)
  }
  if (!is.null(period)) {
    p0 <- as_num(col("period_start"))
    p1 <- as_num(col("period_end"))
    p1[is.na(p1)] <- p0[is.na(p1)]
    p0[is.na(p0)] <- p1[is.na(p0)]
    keep <- keep & !is.na(p0) & p0 <= max(period) & p1 >= min(period)
  }
  if (!is.null(bbox) || !is.null(point)) {
    q <- if (!is.null(bbox)) bbox else c(point[1], point[2], point[1], point[2])
    mode <- if (!is.null(bbox)) bbox_mode else "contains"
    keep <- keep & box_test(as_num(col("west")), as_num(col("south")), as_num(col("east")), as_num(col("north")),
                            q, mode)
  }
  if (!is.null(text) || !is.null(exclude)) {
    txt <- paste(chr(col("title")), chr(if ("keywords" %in% names(x)) x$keywords else ""),
                 chr(if ("description" %in% names(x)) x$description else ""), sep = " \n ")
    if (!is.null(text)) keep <- keep & grepl(paste(text, collapse = "|"), txt, ignore.case = TRUE, perl = TRUE)
    if (!is.null(exclude)) keep <- keep & !grepl(paste(exclude, collapse = "|"), txt, ignore.case = TRUE, perl = TRUE)
  }
  out <- x[keep, , drop = FALSE]
  rownames(out) <- NULL
  out
}

#' Longitude intervals of boxes within -180 to 180: a first interval (a1, b1) and, for boxes that cross the
#' antimeridian, a second interval (a2, b2; NA otherwise)
#' @noRd
lon_intervals <- function(w, e) {
  wrap <- function(v) ifelse(v > 180 | v < -180, ((v + 180) %% 360) - 180, v)
  full <- !is.na(w) & !is.na(e) & (e - w) >= 359.999
  w2 <- wrap(w)
  e2 <- wrap(e)
  e2[!is.na(e) & e == 360] <- 180
  cross <- !is.na(w2) & !is.na(e2) & w2 > e2 & !full
  a1 <- ifelse(full, -180, w2)
  b1 <- ifelse(full, 180, ifelse(cross, 180, e2))
  a2 <- ifelse(cross, -180, NA_real_)
  b2 <- ifelse(cross, e2, NA_real_)
  list(a1 = a1, b1 = b1, a2 = a2, b2 = b2)
}

#' Test entry boxes against a query box (vectorised)
#' @noRd
box_test <- function(w, s, e, n, q, mode) {
  E <- lon_intervals(w, e)
  Q <- lon_intervals(q[1], q[3])
  ov <- function(a, b, c, d) !is.na(a) & !is.na(c) & a <= d & b >= c
  ins <- function(a, b, c, d) !is.na(a) & !is.na(c) & a >= c - 1e-9 & b <= d + 1e-9
  ok <- !is.na(w) & !is.na(s) & !is.na(e) & !is.na(n)
  if (mode == "intersects") {
    lat <- s <= q[4] & n >= q[2]
    lon <- ov(E$a1, E$b1, Q$a1, Q$b1) | ov(E$a1, E$b1, Q$a2, Q$b2) | ov(E$a2, E$b2, Q$a1, Q$b1) |
      ov(E$a2, E$b2, Q$a2, Q$b2)
  } else if (mode == "within") {
    lat <- s >= q[2] & n <= q[4]
    in_q <- function(a, b) ins(a, b, Q$a1, Q$b1) | ins(a, b, Q$a2, Q$b2)
    lon <- in_q(E$a1, E$b1) & (is.na(E$a2) | in_q(E$a2, E$b2))
  } else {
    lat <- s <= q[2] & n >= q[4]
    in_e <- function(a, b) ins(a, b, E$a1, E$b1) | ins(a, b, E$a2, E$b2)
    lon <- in_e(Q$a1, Q$b1) & (is.na(Q$a2) | in_e(Q$a2, Q$b2))
  }
  ok & !is.na(lat) & lat & lon
}

#' Count catalogue entries
#'
#' Counts entries by the values of a column; columns that hold several values
#' separated by semicolons (`themes`, `data_types`, `platforms`, `regions`,
#' `sources`) count an entry once for each value. `by = "decade"` counts
#' publication decades and `by = "records"` sums the records behind the
#' entries (series items and merged versions) by source type.
#'
#' @param x A data frame from [gd_search()], [gd_filter()] or [gd_catalogue()].
#' @param by A column name, `"decade"` or `"records"`.
#' @return A data frame with the values and the number of entries (`entries`).
#' @examples
#' cat <- gd_catalogue()
#' gd_count(cat, "themes")
#' gd_count(cat, "decade")
#' @export
gd_count <- function(x, by = "themes") {
  check_entries(x, "gd_count()")
  if (!is.character(by) || length(by) != 1L || is.na(by)) stop("`by` must be one column name.", call. = FALSE)
  if (identical(by, "decade")) {
    check_columns(x, "year", "gd_count()")
    y <- as_num(x$year)
    d <- ifelse(is.na(y), "not stated", paste0(floor(y / 10) * 10, "s"))
    tab <- table(d)
    out <- data.frame(decade = names(tab), entries = as.integer(tab), stringsAsFactors = FALSE)
    first_year <- suppressWarnings(as.numeric(sub("s$", "", out$decade)))
    out <- out[order(is.na(first_year), first_year), , drop = FALSE]
    rownames(out) <- NULL
    return(out)
  }
  if (identical(by, "records")) {
    check_columns(x, c("source_type", "n_records"), "gd_count()")
    r <- tapply(as_num(x$n_records), chr(x$source_type), sum, na.rm = TRUE)
    out <- data.frame(source_type = names(r), records = as.numeric(r), stringsAsFactors = FALSE)
    out <- out[order(-out$records), , drop = FALSE]
    rownames(out) <- NULL
    return(out)
  }
  check_columns(x, by, "gd_count()")
  v <- unlist(strsplit(chr(x[[by]]), ";", fixed = TRUE))
  v <- trimws(v)
  n_blank <- sum(!nzchar(trimws(chr(x[[by]]))))
  v <- v[nzchar(v)]
  tab <- sort(table(v), decreasing = TRUE)
  out <- data.frame(value = names(tab), entries = as.integer(tab), stringsAsFactors = FALSE)
  if (n_blank) out <- rbind(out, data.frame(value = "not assigned", entries = n_blank))
  names(out)[1] <- by
  out
}

#' Summarise catalogue entries
#'
#' Counts entries by source type, theme, data type, data kind, extent,
#' region, resolution class, decade, licence and access route.
#'
#' @param x A data frame from [gd_search()], [gd_filter()] or [gd_catalogue()].
#' @param top Number of values printed per table.
#' @return An object of class `gd_summary` (a list of tables), printed as a
#'   short report.
#' @examples
#' gd_summary(gd_catalogue())
#' @export
gd_summary <- function(x, top = 8) {
  check_entries(x, "gd_summary()")
  cols <- c("source_type", "themes", "data_types", "data_kind", "extent", "regions", "resolution_class", "decade",
            "licence_class", "access_route")
  cols <- cols[(cols == "decade" & "year" %in% names(x)) | cols %in% names(x)]
  tables <- lapply(cols, function(cn) gd_count(x, cn))
  names(tables) <- cols
  y <- as_num(x$year)
  if ("year_flag" %in% names(x)) y[nzchar(chr(x$year_flag))] <- NA
  structure(list(entries = nrow(x), core = if ("core" %in% names(x)) sum(x$core %in% c(TRUE, "TRUE", "True")) else NA_integer_,
                 records = if ("n_records" %in% names(x)) sum(as_num(x$n_records), na.rm = TRUE) else NA_real_,
                 years = if (any(!is.na(y))) range(y, na.rm = TRUE) else c(NA, NA), tables = tables, top = top),
            class = "gd_summary")
}

#' @export
print.gd_summary <- function(x, ...) {
  num <- function(v) format(v, big.mark = ",", trim = TRUE, scientific = FALSE)
  cat(num(x$entries), " entries",
      if (!is.na(x$core)) paste0(" (", num(x$core), " in the core set)"),
      if (!is.na(x$records)) paste0(", ", num(x$records), " records"),
      if (!anyNA(x$years)) paste0(", published ", x$years[1], "-", x$years[2]), "\n", sep = "")
  labels <- c(source_type = "Source types", themes = "Themes", data_types = "Data types", data_kind = "Data kinds",
              extent = "Extents", regions = "Continents and oceans", resolution_class = "Resolution",
              decade = "Decades", licence_class = "Licences", access_route = "Access")
  for (nm in names(x$tables)) {
    t <- x$tables[[nm]]
    if (!nrow(t)) next
    if (nm != "decade") t <- utils::head(t, x$top)
    cat("\n", labels[[nm]], ": ", paste0(t[[1]], " (", num(t$entries), ")", collapse = ", "), "\n", sep = "")
  }
  invisible(x)
}
