#' Browse entries in a web browser
#'
#' Writes the entries to a self-contained HTML page with a link for every
#' entry, a box that filters the rows as you type and columns that sort when
#' their header is clicked, and opens it in the default browser.
#'
#' @param x A data frame from [gd_search()], [gd_filter()] or [gd_catalogue()].
#' @param file Path of the HTML file; by default a temporary file.
#' @param max Maximum number of entries written (the first ones in the current
#'   order).
#' @param open Logical. Open the page in the browser.
#' @return The path of the HTML file, invisibly.
#' @examples
#' f <- gd_browse(gd_search("lidar", data = gd_catalogue()), open = FALSE)
#' file.exists(f)
#' @export
gd_browse <- function(x, file = NULL, max = 2000, open = interactive()) {
  check_entries(x, "gd_browse()")
  if (is.null(file)) file <- tempfile("geodatacat_", fileext = ".html")
  shown <- utils::head(x, max)
  esc <- function(s) {
    s <- ifelse(is.na(s), "", as.character(s))
    s <- gsub("&", "&amp;", s, fixed = TRUE)
    s <- gsub("<", "&lt;", s, fixed = TRUE)
    s <- gsub(">", "&gt;", s, fixed = TRUE)
    gsub("\"", "&quot;", s, fixed = TRUE)
  }
  col <- function(name) if (name %in% names(shown)) shown[[name]] else rep(NA, nrow(shown))
  link <- ifelse(grepl("^https?://", chr(col("link"))), chr(col("link")), "")
  title <- ifelse(nzchar(link), paste0('<a href="', esc(link), '" target="_blank" rel="noopener">', esc(col("title")),
                                       "</a>"), esc(col("title")))
  items <- ifelse(chr(col("record_class")) == "series", paste0(" <small>(series of ", esc(col("n_records")), ")</small>"), "")
  res <- as_num(col("resolution_m"))
  res_txt <- ifelse(is.na(res), "", ifelse(res >= 1000, paste0(signif(res / 1000, 3), " km"), paste0(signif(res, 3), " m")))
  p0 <- chr(col("period_start"))
  p1 <- chr(col("period_end"))
  period <- ifelse(nzchar(p0) & nzchar(p1) & p0 != p1, paste0(p0, "-", p1), ifelse(nzchar(p0), p0, p1))
  cells <- cbind(paste0(title, items), esc(col("year")), esc(gsub(";", ", ", chr(col("themes")))),
                 esc(gsub(";", ", ", chr(col("data_types")))), esc(res_txt), esc(period),
                 esc(paste0(chr(col("extent")), ifelse(nzchar(chr(col("regions"))),
                                                       paste0(": ", gsub(";", ", ", chr(col("regions")))), ""))),
                 esc(col("host")), esc(col("access_route")), esc(col("licence_class")),
                 ifelse(col("core") %in% c(TRUE, "TRUE", "True"), "yes", ""))
  head <- c("Title", "Year", "Themes", "Data types", "Resolution", "Period", "Extent", "Host", "Access", "Licence",
            "Core")
  rows <- apply(cells, 1, function(r) paste0("<tr>", paste0("<td>", r, "</td>", collapse = ""), "</tr>"))
  note <- if (nrow(x) > max) paste0(" (the first ", format(max, big.mark = ","), " of ", format(nrow(x), big.mark = ","), ")") else ""
  html <- c("<!DOCTYPE html>", "<html lang=\"en\"><head><meta charset=\"utf-8\">",
            "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">",
            "<title>geodatacat results</title>",
            "<style>",
            "body{font-family:system-ui,-apple-system,'Segoe UI',sans-serif;margin:1.5rem;color:#1f2a2e;}",
            "h1{font-size:1.25rem;margin:0 0 .5rem 0;} p{margin:.25rem 0 1rem 0;color:#4a5a60;}",
            "input{width:100%;max-width:32rem;padding:.45rem .6rem;font-size:1rem;border:1px solid #b8c4c6;border-radius:4px;}",
            "table{border-collapse:collapse;width:100%;margin-top:1rem;font-size:.86rem;}",
            "th{position:sticky;top:0;background:#14524F;color:#fff;text-align:left;padding:.45rem;cursor:pointer;}",
            "td{border-bottom:1px solid #e1e7e8;padding:.4rem;vertical-align:top;}",
            "tr:nth-child(even) td{background:#f4f8f8;} a{color:#1B6F8C;}",
            "</style></head><body>",
            paste0("<h1>Geodata catalogue entries", note, "</h1>"),
            paste0("<p>", format(nrow(shown), big.mark = ","), " entries. Type to filter the rows; click a column header to sort.</p>"),
            "<input id=\"q\" type=\"search\" placeholder=\"Filter rows\" oninput=\"filt()\">",
            "<table id=\"t\"><thead><tr>", paste0("<th onclick=\"srt(", seq_along(head) - 1, ")\">", head, "</th>", collapse = ""),
            "</tr></thead><tbody>", rows, "</tbody></table>",
            "<script>",
            "function filt(){var q=document.getElementById('q').value.toLowerCase();",
            "document.querySelectorAll('#t tbody tr').forEach(function(r){r.style.display=r.textContent.toLowerCase().indexOf(q)>-1?'':'none';});}",
            "var dir={};function srt(c){var b=document.querySelector('#t tbody');var rs=Array.from(b.rows);dir[c]=!dir[c];",
            "rs.sort(function(a,e){var x=a.cells[c].textContent,y=e.cells[c].textContent;var nx=parseFloat(x),ny=parseFloat(y);",
            "var r=(!isNaN(nx)&&!isNaN(ny))?nx-ny:x.localeCompare(y);return dir[c]?r:-r;});rs.forEach(function(r){b.appendChild(r);});}",
            "</script></body></html>")
  writeLines(enc2utf8(html), file, useBytes = TRUE)
  if (open) utils::browseURL(file)
  invisible(file)
}
