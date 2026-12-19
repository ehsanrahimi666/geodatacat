#' Find catalogue entries by DOI
#'
#' Looks up DOIs among the dataset DOIs of the catalogue, the DOIs of their
#' versions, copies and parts, and the DOIs of related articles, so that the
#' datasets of a published article can be found from the article's DOI. Series entries list their items
#' in [gd_items()]; item DOIs are not searched here.
#'
#' @param doi One or more DOIs, with or without a `https://doi.org/`,
#'   `doi.org/` or `doi:` prefix; DOIs are compared without regard to case.
#' @param data A catalogue data frame, by default [gd_catalogue()].
#' @return A data frame of the matching entries with `doi_query` (the DOI
#'   looked up) and `doi_role` ("dataset", "version or part" or "related
#'   article") added; an entry found by several DOIs appears once per DOI.
#' @examples
#' cat <- gd_catalogue()
#' gd_doi(cat$doi[1], data = cat)
#' @export
gd_doi <- function(doi, data = gd_catalogue()) {
  if (!is.character(doi) || length(doi) < 1L || anyNA(doi)) stop("`doi` must be one or more DOIs.", call. = FALSE)
  bad <- doi[!is_doi(doi)]
  if (length(bad)) stop("Not a DOI: ", paste0("'", bad, "'", collapse = ", "), call. = FALSE)
  check_columns(data, "doi", "gd_doi()")
  parts <- lapply(unique(normalise_doi(doi)), function(d) {
    role <- doi_match(d, data)
    keep <- role != ""
    if (!any(keep)) return(NULL)
    out <- data[keep, , drop = FALSE]
    out$doi_query <- d
    out$doi_role <- c(doi = "dataset", member = "version or part", article = "related article")[role[keep]]
    out
  })
  parts <- parts[!vapply(parts, is.null, logical(1))]
  if (!length(parts)) {
    message("None of the DOIs is in this catalogue release.")
    out <- data[0, , drop = FALSE]
    out$doi_query <- character(0)
    out$doi_role <- character(0)
    return(out)
  }
  out <- do.call(rbind, parts)
  rownames(out) <- NULL
  out
}

#' Is a string a DOI?
#' @noRd
is_doi <- function(q) grepl("^10\\.[0-9]{4,9}/\\S+$", normalise_doi(q))

#' DOI without prefix, URL encoding or trailing punctuation, in lower case
#' @noRd
normalise_doi <- function(x) {
  x <- trimws(x)
  x <- sub("^(https?://)?(dx\\.)?doi\\.org/|^doi:\\s*", "", x, ignore.case = TRUE)
  enc <- grepl("%[0-9A-Fa-f]{2}", x)
  x[enc] <- vapply(x[enc], utils::URLdecode, character(1), USE.NAMES = FALSE)
  tolower(sub("[.,;:]+$", "", x))
}

#' Role of a DOI in each catalogue entry: "doi", "member", "article" or ""
#'
#' In the columns that list several DOIs, a semicolon inside a DOI is written
#' as %3B, so the DOI is encoded the same way before it is looked up there.
#' @noRd
doi_match <- function(d, data) {
  d_list <- gsub(";", "%3b", d, fixed = TRUE)
  in_list <- function(col) {
    out <- rep(FALSE, nrow(data))
    if (!col %in% names(data)) return(out)
    v <- tolower(chr(data[[col]]))
    cand <- which(grepl(d_list, v, fixed = TRUE))
    if (length(cand)) {
      out[cand] <- vapply(strsplit(v[cand], ";", fixed = TRUE), function(s) d_list %in% trimws(s), logical(1))
    }
    out
  }
  own <- tolower(chr(data$doi)) == d
  ifelse(own, "doi", ifelse(in_list("member_dois"), "member", ifelse(in_list("related_paper_dois"), "article", "")))
}

#' Open the links of catalogue entries
#'
#' Opens the links (DOI addresses, catalogue pages or download addresses) of selected entries in
#' the default browser.
#'
#' @param x A data frame from [gd_search()], [gd_filter()] or [gd_catalogue()].
#' @param rows Row numbers of the entries to open.
#' @param max Maximum number of pages opened at once.
#' @return The links, invisibly.
#' @examples
#' \dontrun{
#' gd_open(gd_search("lidar"), rows = 1:3)
#' }
#' @export
gd_open <- function(x, rows = 1, max = 10) {
  rows <- rows[rows >= 1 & rows <= nrow(x)]
  if (length(rows) > max) stop("Asked to open ", length(rows), " pages; raise `max` to open more than ", max, ".", call. = FALSE)
  links <- x$link[rows]
  links <- links[!is.na(links) & grepl("^https?://", links)]
  for (l in links) utils::browseURL(l)
  invisible(links)
}
