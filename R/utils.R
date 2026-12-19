# Shared helpers.

.gd_cache <- new.env(parent = emptyenv())

#' Convert to numbers without coercion warnings
#'
#' @param v A vector.
#' @return A numeric vector; values that are not plain numbers become `NA`.
#' @noRd
as_num <- function(v) {
  if (is.numeric(v)) return(as.numeric(v))
  v <- trimws(as.character(v))
  out <- rep(NA_real_, length(v))
  ok <- !is.na(v) & grepl("^-?[0-9]+(\\.[0-9]+)?([eE][-+]?[0-9]+)?$", v)
  out[ok] <- as.numeric(v[ok])
  out
}

#' Character vector with missing values as empty strings
#' @noRd
chr <- function(v) {
  v <- as.character(v)
  v[is.na(v)] <- ""
  v
}

#' Stop with a clear message when columns are missing
#' @noRd
check_columns <- function(data, cols, fun) {
  miss <- setdiff(cols, names(data))
  if (length(miss)) {
    stop(fun, " needs the column(s) ", paste(miss, collapse = ", "), ", which the data do not have.", call. = FALSE)
  }
}

#' Stop with a clear message when a regular expression does not compile
#' @noRd
check_regex <- function(pattern, arg) {
  ok <- tryCatch({
    grepl(pattern, "", perl = TRUE)
    TRUE
  }, warning = function(w) conditionMessage(w), error = function(e) conditionMessage(e))
  if (!isTRUE(ok)) stop("`", arg, "` is not a valid regular expression: ", ok, call. = FALSE)
  invisible(TRUE)
}

#' Regular-expression match on a subset of rows (others FALSE), with Unicode word characters
#' @noRd
grepl_on <- function(pattern, x, rows) {
  out <- rep(FALSE, length(x))
  if (any(rows)) out[rows] <- grepl(paste0("(*UCP)", pattern), x[rows], ignore.case = TRUE, perl = TRUE)
  out
}

#' Escape regular-expression characters
#' @noRd
escape_regex <- function(x) gsub("([][{}()+*^$|\\\\?.])", "\\\\\\1", x)

#' Rows whose ";"-separated list in a column holds any of the wanted values
#' @noRd
has_any <- function(values, wanted) {
  v <- paste0(";", chr(values), ";")
  out <- rep(FALSE, length(v))
  for (w in wanted) out <- out | grepl(paste0(";", w, ";"), v, fixed = TRUE)
  out
}

#' Stop unless `x` is a data frame of catalogue entries
#' @noRd
check_entries <- function(x, fun) {
  if (!is.data.frame(x)) {
    stop("`x` must be a data frame from gd_search(), gd_filter() or gd_catalogue() (", fun, ").", call. = FALSE)
  }
}

#' Read a JSON document from a URL
#' @noRd
get_json <- function(url, simplify = FALSE) {
  old <- options(timeout = max(300, getOption("timeout")))
  on.exit(options(old))
  tmp <- tempfile(fileext = ".json")
  on.exit(unlink(tmp), add = TRUE)
  utils::download.file(url, tmp, quiet = TRUE, mode = "wb")
  jsonlite::fromJSON(tmp, simplifyVector = simplify)
}
