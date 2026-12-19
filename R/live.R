#' Find datasets beyond the catalogue release with live queries
#'
#' Queries the DataCite REST API (titles, subjects and descriptions of
#' datasets, collections and images) and the collections of a STAC API (such
#' as Microsoft Planetary Computer or any API listed in STAC Index) for
#' datasets that a catalogue release does not hold, for example datasets
#' registered after the release. Records already in the catalogue (by DOI, or
#' for STAC by collection address) are dropped. Results are not screened or
#' classified: check them before use. An internet connection is needed.
#'
#' @param query A single search string (words or a quoted phrase).
#' @param n Maximum number of records per source (DataCite: at most 1,000).
#' @param data A catalogue data frame, by default [gd_catalogue()].
#' @param source "datacite", "stac" or both.
#' @param stac_api Address of a STAC API (its root, without `/collections`).
#' @return A data frame with the columns `source`, `doi`, `title`, `year`,
#'   `publisher`, `link` and `status` ("not in release").
#' @examples
#' \dontrun{
#' gd_live("glacier velocity", n = 50)
#' gd_live("sentinel", source = "stac")
#' }
#' @export
gd_live <- function(query, n = 100, data = gd_catalogue(), source = "datacite",
                    stac_api = "https://planetarycomputer.microsoft.com/api/stac/v1") {
  if (!is.character(query) || length(query) != 1L || is.na(query) || !nzchar(trimws(query))) {
    stop("`query` must be a single non-empty character string.", call. = FALSE)
  }
  if (!is.numeric(n) || length(n) != 1L || is.na(n) || n < 1) stop("`n` must be a positive number.", call. = FALSE)
  source <- match.arg(source, c("datacite", "stac"), several.ok = TRUE)
  check_columns(data, c("doi", "link"), "gd_live()")
  parts <- lapply(source, function(src) {
    tryCatch(if (src == "datacite") live_datacite(query, n) else live_stac(query, n, stac_api), error = function(e) {
      warning("No records from ", src, ": ", conditionMessage(e), call. = FALSE)
      live_empty()
    })
  })
  out <- do.call(rbind, parts)
  members <- if ("member_dois" %in% names(data)) chr(data$member_dois) else rep("", nrow(data))
  known <- tolower(trimws(unlist(strsplit(paste(members, chr(data$doi), sep = ";"), ";", fixed = TRUE))))
  links <- sub("/+$", "", tolower(chr(data$link)))
  drop <- (!is.na(out$doi) & out$doi %in% known) | sub("/+$", "", tolower(out$link)) %in% links
  out <- out[!drop, , drop = FALSE]
  rownames(out) <- NULL
  out
}

#' Escape characters with a meaning in Lucene queries
#' @noRd
lucene_escape <- function(s) gsub('([+\\-!(){}\\[\\]^"~*?:\\\\/&|<>=])', "\\\\\\1", s, perl = TRUE)

#' Empty result of a live query
#' @noRd
live_empty <- function() {
  data.frame(source = character(0), doi = character(0), title = character(0), year = integer(0),
             publisher = character(0), link = character(0), status = character(0), stringsAsFactors = FALSE)
}

#' Datasets, collections and images registered in DataCite
#' @noRd
live_datacite <- function(query, n) {
  term <- lucene_escape(gsub("\\s+", " ", trimws(query)))
  if (grepl(" ", term)) term <- paste0('"', term, '"')
  q <- sprintf("titles.title:(%1$s) OR subjects.subject:(%1$s) OR descriptions.description:(%1$s)", term)
  url <- paste0("https://api.datacite.org/dois?resource-type-id=dataset,collection,image&page%5Bsize%5D=",
                min(as.integer(n), 1000L), "&query=", utils::URLencode(q, reserved = TRUE))
  recs <- get_json(url)$data
  if (length(recs) == 0) return(live_empty())
  do.call(rbind, lapply(recs, function(r) {
    a <- r$attributes
    pub <- a$publisher
    if (is.list(pub)) pub <- pub$name
    data.frame(source = "datacite", doi = tolower(a$doi),
               title = if (length(a$titles) && !is.null(a$titles[[1]]$title)) a$titles[[1]]$title else NA_character_,
               year = if (is.null(a$publicationYear)) NA_integer_ else as.integer(a$publicationYear),
               publisher = if (is.null(pub)) NA_character_ else pub,
               link = paste0("https://doi.org/", tolower(a$doi)), status = "not in release", stringsAsFactors = FALSE)
  }))
}

#' Collections of a STAC API whose title, description or keywords contain every word of the query
#' @noRd
live_stac <- function(query, n, api) {
  api <- sub("/+$", "", api)
  url <- paste0(api, "/collections")
  cols <- list()
  while (!is.null(url) && length(cols) < 5000) {
    res <- get_json(url)
    cols <- c(cols, res$collections)
    nxt <- Filter(function(l) identical(l$rel, "next"), res$links)
    url <- if (length(nxt) && length(res$collections)) nxt[[1]]$href else NULL
  }
  if (!length(cols)) return(live_empty())
  words <- tolower(strsplit(trimws(gsub('"', "", query)), "\\s+")[[1]])
  text <- vapply(cols, function(c) tolower(paste(c$title, c$description, paste(unlist(c$keywords), collapse = " "))),
                 character(1))
  hit <- Reduce(`&`, lapply(words, function(w) grepl(w, text, fixed = TRUE)))
  cols <- utils::head(cols[hit], n)
  if (!length(cols)) return(live_empty())
  do.call(rbind, lapply(cols, function(c) {
    iv <- unlist(c$extent$temporal$interval)
    data.frame(source = "stac", doi = NA_character_, title = if (is.null(c$title)) c$id else c$title,
               year = suppressWarnings(as.integer(substr(iv[1], 1, 4))),
               publisher = if (length(c$providers)) c$providers[[1]]$name else NA_character_,
               link = paste0(api, "/collections/", c$id), status = "not in release", stringsAsFactors = FALSE)
  }))
}
