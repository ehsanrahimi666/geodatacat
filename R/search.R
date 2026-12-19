#' Search the catalogue
#'
#' Finds entries by free text, by a search alias or by DOI, and ranks them.
#'
#' A query is read in this order:
#'
#' * **DOIs** (`10.` followed by a prefix and a suffix, with or without a
#'   `doi.org` address or `doi:`) return the entries with that DOI as their own
#'   DOI, as a merged version, copy or part, or as the DOI of a related article;
#'   see [gd_doi()].
#' * **Search aliases** listed by `gd_vocabulary("aliases")`: abbreviations and
#'   common names of data types and variables (such as "DEM", "lidar", "UAV",
#'   "NDVI", "land cover", "precipitation" or "nighttime lights") are expanded
#'   to the words that datasets use for them, so that "DEM" also finds digital
#'   terrain and surface models. Set `aliases = FALSE` to search the words as
#'   written.
#' * **Free text** follows a simple syntax: words must all appear (in any order
#'   and without regard to case; singular and plural forms are matched);
#'   `"quoted phrases"` must appear as written; `OR` (in capitals) between two
#'   terms accepts either; a term preceded by `-` must not appear; `*` at the
#'   end of a word matches any ending (`glacier*`). With `regex = TRUE` the
#'   query is a Perl-compatible regular expression instead.
#'
#' Several queries can be given at once: `combine = "any"` returns the entries
#' found by any of them and `combine = "all"` those found by all of them (for
#' example `c("flood*", "Sentinel-1")`).
#'
#' Results are ranked: 1, DOI matches, and entries of the core set and
#' reference resources found in the title; 2, other entries found in the
#' title; 3, entries of the core set found only in keywords or descriptions;
#' 4, other entries found only in keywords or descriptions; 5, supplementary
#' files of publications. Within a rank, entries of agency catalogues and
#' cloud platforms (the producers' and platforms' collections) come first,
#' then entries with more citations and downloads, then newer entries; see
#' [gd_sort()] for other
#' orders. Narrow the results with [gd_filter()] (theme, data type, place,
#' bounding box, resolution, period, licence and more).
#'
#' @param query One or more character strings.
#' @param data A catalogue data frame, by default [gd_catalogue()].
#' @param fields Columns searched: by default `title`, `keywords` and
#'   `description`; use `"title"` alone for fewer, more precise results, or add
#'   others such as `publisher`, `host` or `platforms`.
#' @param combine With several queries, "any" or "all".
#' @param aliases Logical. Expand search aliases.
#' @param regex Logical. Read queries as regular expressions.
#' @param sort Order of the results: "rank" (default), "newest", "oldest",
#'   "citations", "downloads", "resolution" (finest first) or "title"; see
#'   [gd_sort()].
#' @return A data frame of matching entries with added `match` ("DOI", "alias"
#'   or "text"), `in_title` (whether the query was found in the title) and
#'   `rank` columns, and a `query` column when several queries are given.
#' @examples
#' cat <- gd_catalogue()
#' dem <- gd_search("DEM", data = cat)
#' floods <- gd_search(c("flood*", "Sentinel-1"), combine = "all", data = cat)
#' rain <- gd_search('"precipitation" OR rainfall -station*', data = cat)
#' @export
gd_search <- function(query, data = gd_catalogue(), fields = c("title", "keywords", "description"),
                      combine = c("any", "all"), aliases = TRUE, regex = FALSE, sort = "rank") {
  if (!is.character(query) || length(query) < 1L || anyNA(query) || !all(nzchar(trimws(query)))) {
    stop("`query` must be one or more non-empty character strings.", call. = FALSE)
  }
  if (!is.character(fields) || !length(fields)) stop("`fields` must name at least one column.", call. = FALSE)
  combine <- match.arg(combine)
  check_entries(data, "gd_search()")
  check_columns(data, unique(c("title", "record_class", fields)), "gd_search()")
  idx <- search_index(data, fields)
  hits <- lapply(query, function(q) search_one(q, data, idx, aliases, regex))
  n <- nrow(data)
  if (length(hits) == 1L) {
    match <- hits[[1]]$match
    in_title <- hits[[1]]$in_title
    keep <- match != ""
  } else {
    found <- matrix(vapply(hits, function(h) h$match != "", logical(n)), nrow = n)
    keep <- if (combine == "any") rowSums(found) > 0 else rowSums(found) == length(query)
    match <- rep("", n)
    for (lab in c("text", "alias", "DOI")) for (h in hits) match[h$match == lab] <- lab
    in_title <- Reduce(`|`, lapply(hits, function(h) h$in_title & h$match != ""))
    which_q <- rep("", n)
    for (i in seq_along(query)) {
      f <- found[, i] & keep
      which_q[f] <- ifelse(nzchar(which_q[f]), paste(which_q[f], query[i], sep = "; "), query[i])
    }
  }
  if (!any(keep)) message("No entries for ", paste0("'", query, "'", collapse = " / "), " in this catalogue release.")
  out <- data[keep, , drop = FALSE]
  out$match <- match[keep]
  out$in_title <- in_title[keep]
  if (length(query) > 1L) out$query <- which_q[keep]
  gd_sort(gd_rank(out), by = sort)
}

#' Search index of a catalogue: searched text, its lower-case copy and titles, kept for the last catalogue searched
#' @noRd
search_index <- function(data, fields) {
  key <- list(nrow(data), fields, data$entry_id[c(1, nrow(data))], data$title[c(1, nrow(data))])
  idx <- .gd_cache$index
  if (!is.null(idx) && identical(idx$key, key)) return(idx)
  parts <- lapply(fields, function(f) chr(data[[f]]))
  text <- if (nrow(data)) do.call(paste, c(parts, sep = " \n ")) else character(0)
  idx <- list(key = key, text = text, low = tolower(text), title = chr(data$title))
  .gd_cache$index <- idx
  idx
}

#' Search one query
#' @return A list with `match` (label or "") and `in_title` (logical), one value per catalogue row.
#' @noRd
search_one <- function(q, data, idx, aliases, regex) {
  n <- nrow(data)
  q <- trimws(q)
  if (is_doi(q)) {
    role <- doi_match(normalise_doi(q), data)
    return(list(match = ifelse(role != "", "DOI", ""), in_title = role != ""))
  }
  if (regex) {
    check_regex(q, "query")
    hit <- grepl_on(q, idx$text, rep(TRUE, n))
    return(list(match = ifelse(hit, "text", ""), in_title = hit & grepl_on(q, idx$title, hit)))
  }
  al <- if (aliases) alias_pattern(q) else NULL
  if (!is.null(al)) {
    hit <- grepl_on(al$pattern, idx$text, rep(TRUE, n))
    if (!is.na(al$not)) hit <- hit & !grepl_on(al$not, idx$text, hit)
    return(list(match = ifelse(hit, "alias", ""), in_title = hit & grepl_on(al$pattern, idx$title, hit)))
  }
  pq <- parse_query(q)
  hit <- eval_query(pq, idx$text, idx$low)
  in_title <- hit & eval_query(pq, idx$title, any_term = TRUE, rows = hit)
  list(match = ifelse(hit, "text", ""), in_title = in_title)
}

#' Regular expressions of a search alias (`pattern`, and `not` for entries that
#' use the abbreviation in another sense, or NA), or NULL
#' @noRd
alias_pattern <- function(q) {
  a <- gd_vocabulary("aliases")
  i <- match(tolower(trimws(q)), tolower(a$value))
  if (is.na(i)) return(NULL)
  def <- sub("^pattern: ", "", a$definition[i])
  parts <- strsplit(def, " ; not: ", fixed = TRUE)[[1]]
  list(pattern = parts[1], not = if (length(parts) > 1) parts[2] else NA_character_)
}

#' Parse the free-text query syntax
#'
#' @return A list with `clauses` (a list of named character vectors of alternative regular expressions, all clauses
#'   required; names are literal stems used to skip rows) and `exclude` (regular expressions that must not match).
#' @noRd
parse_query <- function(q) {
  tokens <- regmatches(q, gregexpr('-?"[^"]+"|\\S+', q))[[1]]
  if (length(tokens) > 50) stop("The query has more than 50 terms; split it into several queries.", call. = FALSE)
  clauses <- list()
  exclude <- character(0)
  join_next <- FALSE
  for (tk in tokens) {
    if (tk == "OR") {
      join_next <- length(clauses) > 0
      next
    }
    neg <- startsWith(tk, "-") && nchar(tk) > 1
    if (neg) tk <- substring(tk, 2)
    rx <- term_regex(tk)
    if (is.null(rx)) next
    first <- strsplit(trimws(gsub('"', "", tk)), "\\s+")[[1]][1]
    names(rx) <- tolower(stem_of(sub("\\*+$", "", first)))
    if (neg) {
      exclude <- c(exclude, rx)
    } else if (join_next) {
      clauses[[length(clauses)]] <- c(clauses[[length(clauses)]], rx)
    } else {
      clauses[[length(clauses) + 1L]] <- rx
    }
    join_next <- FALSE
  }
  list(clauses = clauses, exclude = exclude)
}

#' Shortest literal part shared by the singular and plural forms of a word
#' @noRd
stem_of <- function(w) {
  n <- nchar(w)
  if (grepl("ies$", w, ignore.case = TRUE) && n > 4) return(substring(w, 1, n - 3))
  if (grepl("[^aeiou]y$", w, ignore.case = TRUE)) return(substring(w, 1, n - 1))
  if (grepl("es$", w, ignore.case = TRUE) && n > 3) return(substring(w, 1, n - 2))
  if (grepl("[^su]s$", w, ignore.case = TRUE) && n > 3) return(substring(w, 1, n - 1))
  w
}

#' Regular expression of a word with its singular and plural forms
#' @noRd
word_forms <- function(w) {
  e <- function(s) escape_regex(s)
  n <- nchar(w)
  if (grepl("ies$", w, ignore.case = TRUE) && n > 4) return(paste0(e(substring(w, 1, n - 3)), "(y|ies)"))
  if (grepl("[^aeiou]y$", w, ignore.case = TRUE)) return(paste0(e(substring(w, 1, n - 1)), "(y|ies)"))
  if (grepl("es$", w, ignore.case = TRUE) && n > 3) {
    return(paste0("(", e(substring(w, 1, n - 2)), "|", e(substring(w, 1, n - 1)), ")(s|es)?"))
  }
  if (grepl("[^su]s$", w, ignore.case = TRUE) && n > 3) return(paste0(e(substring(w, 1, n - 1)), "(s|es)?"))
  paste0(e(w), "(s|es)?")
}

#' Regular expression of one search term
#' @noRd
term_regex <- function(tk) {
  phrase <- grepl('^".*"$', tk)
  tk <- gsub('^"|"$', "", tk)
  if (!nzchar(trimws(tk))) return(NULL)
  words <- strsplit(trimws(tk), "\\s+")[[1]]
  one <- function(w, last) {
    wild <- endsWith(w, "*")
    w <- sub("\\*+$", "", w)
    if (!nzchar(w)) return(if (wild) "\\w+" else NULL)
    if (wild) return(paste0(escape_regex(w), "\\w*"))
    if (!last || grepl("[0-9]$", w)) return(escape_regex(w))
    word_forms(w)
  }
  parts <- unlist(lapply(seq_along(words), function(i) one(words[i], i == length(words))))
  if (!length(parts)) return(NULL)
  body <- paste(parts, collapse = if (phrase) "[\\s-]+" else "\\s+")
  paste0("(?<![\\w])", body, "(?![\\w])")
}

#' Evaluate a parsed query
#'
#' @param low Lower-case copy of `text`, used to skip rows that cannot match (each term's first word must occur).
#' @param any_term With `TRUE`, an entry passes if any required clause matches (used to tell title matches).
#' @param rows Rows to evaluate (others are FALSE).
#' @noRd
eval_query <- function(pq, text, low = NULL, any_term = FALSE, rows = NULL) {
  n <- length(text)
  if (is.null(rows)) rows <- rep(TRUE, n)
  if (!length(pq$clauses) || !n) return(rep(FALSE, n))
  cand <- rows
  if (!is.null(low) && !any_term) {
    for (alts in pq$clauses) {
      stems <- names(alts)
      if (any(is.na(stems) | !nzchar(stems))) next
      ok <- rep(FALSE, n)
      for (st in unique(stems)) ok <- ok | grepl(st, low, fixed = TRUE)
      cand <- cand & ok
    }
  }
  m <- matrix(vapply(pq$clauses, function(alts) grepl_on(paste0("(", paste(alts, collapse = ")|("), ")"), text, cand),
                     logical(n)), nrow = n)
  keep <- if (any_term) rowSums(m) > 0 else rowSums(m) == ncol(m)
  for (ex in pq$exclude) keep <- keep & !grepl_on(ex, text, keep)
  keep
}

#' Rank catalogue entries
#' @noRd
gd_rank <- function(x) {
  if (nrow(x) == 0) {
    x$rank <- integer(0)
    return(x)
  }
  core <- if ("core" %in% names(x)) x$core %in% TRUE else rep(FALSE, nrow(x))
  cls <- chr(x$record_class)
  in_title <- if ("in_title" %in% names(x)) x$in_title else rep(TRUE, nrow(x))
  doi <- if ("match" %in% names(x)) x$match == "DOI" else rep(FALSE, nrow(x))
  x$rank <- ifelse(cls == "supplement", 5L,
            ifelse(doi | (in_title & (core | cls == "reference resource")), 1L,
            ifelse(in_title, 2L, ifelse(core, 3L, 4L))))
  x
}

#' Order catalogue entries
#'
#' @param x A data frame from [gd_search()], [gd_filter()] or [gd_catalogue()].
#' @param by "rank" (rank, then entries of agency catalogues and cloud
#'   platforms, then citations and downloads, then newest; entries
#'   without a rank get one from the core set and record class), "newest",
#'   "oldest", "citations", "downloads", "resolution" (finest first) or
#'   "title". Entries without the value sorted on come last.
#' @return `x` in the requested order.
#' @examples
#' x <- gd_search("land cover", data = gd_catalogue())
#' head(gd_sort(x, "resolution")$resolution_m)
#' @export
gd_sort <- function(x, by = c("rank", "newest", "oldest", "citations", "downloads", "resolution", "title")) {
  by <- match.arg(by)
  check_entries(x, "gd_sort()")
  if (nrow(x) == 0) return(x)
  col <- function(name) if (name %in% names(x)) x[[name]] else rep(NA, nrow(x))
  year <- as_num(col("year"))
  use <- rowSums(cbind(as_num(col("citations")), as_num(col("downloads"))), na.rm = TRUE)
  ord <- switch(by,
    rank = {
      r <- if ("rank" %in% names(x)) x$rank else gd_rank(x)$rank
      producer <- chr(col("source_type")) %in% c("agency catalogue", "cloud platform")
      order(r, !producer, -use, -ifelse(is.na(year), 0, year))
    },
    newest = order(-ifelse(is.na(year), -Inf, year), -use),
    oldest = order(ifelse(is.na(year), Inf, year), -use),
    citations = order(-ifelse(is.na(as_num(col("citations"))), -1, as_num(col("citations"))), -use),
    downloads = order(-ifelse(is.na(as_num(col("downloads"))), -1, as_num(col("downloads"))), -use),
    resolution = order(ifelse(is.na(as_num(col("resolution_m"))), Inf, as_num(col("resolution_m"))), -use),
    title = order(tolower(chr(col("title")))))
  out <- x[ord, , drop = FALSE]
  rownames(out) <- NULL
  out
}
